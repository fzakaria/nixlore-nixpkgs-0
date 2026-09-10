From: "Wenceslaw" <Wenceslaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.torch
Date: Thu, 10 Sep 2026 22:10:07 +0000
Message-ID: <560210.c5626111800@nixpkgs.nixlore.dev>
In-Reply-To: <560210@nixpkgs.nixlore.dev>
References: <560210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560210#issuecomment-5626111800
X-GitHub-Login: Wenceslaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> suggests torch should support 0.11b release of `aotriton` which is older than the 0.11.1b release currently packaged, curious.

That `#else` arm is dead code upstream, and it does not compile. `cmake/External/aotriton.cmake` at v2.13.0 hardcodes `__AOTRITON_VER "0.12b"`, so anyone using the vendored download never builds the `< 0.12` path. nixpkgs sets `AOTRITON_INSTALLED_PREFIX` to a **0.11.1b** build, so we are essentially the only consumer that reaches it.

Two things are wrong with it. The first is the plain typo you found — the parameter was renamed `cookie` → `self` for the 0.12 API but the pre-0.12 arm still dereferences the old name (introduced by pytorch#184288). Fixing that identifier lets `attention.hip` compile, and then it fails again further on, because 0.11.1b genuinely lacks three members that the same arm uses:

| member | used at |
| --- | --- |
| `attn_options::deterministic` | `attention_backward.hip:634`, `mha_all_aot.hip:683,889` |
| `attn_fwd_params::seq_strides_q` / `_k` | `mha_all_aot.hip:498-499` |
| `VarlenType::StridedVarlen` | `mha_all_aot.hip:487` (0.11 spells it `strided_varlen`) |

So this is not patchable without forking torch's attention dispatch and silently dropping deterministic backward + strided varlen. **torch 2.13.0 requires aotriton >= 0.12.**

Bumping the source recipe to 0.12b does not work either: 0.12b adds a `v3src` that clones AITER over the network *at configure time* (`v3src/CMakeLists.txt`, `git clone --depth 1 --branch v0.1.11 https://github.com/ROCm/aiter.git`), which the sandbox forbids, and `AITER_DIR` is a plain `set()` with no override hook. On the way there you also hit two smaller 0.12b-only requirements: `AOTRITON_GIT_TREESHA1` must be supplied (the recipe's `postFetch` strips `.git`) and it must be an **environment** variable, not a `-D` flag, because the guard reads `if(DEFINED ENV{...})` and the `else()` clobbers a cache value; plus a new `find_package(Git REQUIRED)`.

### What worked

Use upstream's prebuilt release tarballs — the same artifacts pytorch downloads by default. Their hashes match v2.13.0's `__AOTRITON_SHA256_LIST` / `__AOTRITON_IMAGE_SHA256_LIST`:
```nix
stdenv.mkDerivation {
  pname = "aotriton"; version = "0.12b";
  srcs = [
    (fetchurl {
      url = "https://github.com/ROCm/aotriton/releases/download/0.12b/aotriton-0.12b-manylinux_2_28_x86_64-rocm7.2-shared.tar.gz";
      hash = "sha256-W5fo0EGxYMhAhZYfPTvXuYkGQrFGussEyZGqmtao3Kg=";
    })
    # image family must match your target GPU; gfx120x = RDNA4
    (fetchurl {
      url = "https://github.com/ROCm/aotriton/releases/download/0.12b/aotriton-0.12b-images-amd-gfx120x.tar.gz";
      hash = "sha256-aFclEc5kh6g/kBS9JVvWnIlD+H0Mk71XstqsX7xsecE=";
    })
  ];
  unpackPhase = ''
    runHook preUnpack
    for s in $srcs; do tar xzf "$s"; done
    cd aotriton
    runHook postUnpack
  '';
  nativeBuildInputs = [ autoPatchelfHook ];
  buildInputs = [ rocmPackages.clr xz stdenv.cc.cc.lib ];
  dontConfigure = true; dontBuild = true;
  installPhase = ''
    runHook preInstall
    mkdir -p $out && cp -r lib include $out/
    runHook postInstall
  '';
}
```
torch itself needs no change, since nixpkgs already points `AOTRITON_INSTALLED_PREFIX` at `rocmPackages.aotriton`.

Two gotchas worth knowing:

- **Do fetch the image tarball**, not just the runtime. A no-image build still links and compiles, but a missing `.aks2` surfaces as `hipErrorInvalidImage` at the first SDPA call — `packed_kernel_common.cc` returns a null image and `on_device_kernel.cc` turns that into an error. Torch selects the backend on arch/dtype without checking whether the blob exists, so there is **no** fallback to math/mem-efficient.
- **Keep the images in the same `lib/` as the `.so`** — they are located at runtime via `dladdr()` + `/aotriton.images`.

The shebang fix is still needed independently: `patchShebangs --build aten/src/ATen/native/transformers/hip/flash_attn/ck/add_make_kernel_pt.sh` in `postPatch` (it runs at configure time, so `fixupPhase` is too late).

Verified on gfx1201 (Radeon AI PRO R9700), ROCm 7.2.3, torch 2.13.0 from nixos-unstable: builds clean and serves correctly under vLLM — ~15k tokens generated across up to 32 concurrent streams with no aotriton-related errors.

I have this working locally but only for one image family and one ROCm version, so it is not a general nixpkgs patch as-is. Happy to open a PR bumping `rocmPackages.aotriton` to the prebuilt 0.12b if maintainers prefer that over a source bump — the source route looks blocked on the AITER network fetch regardless.
