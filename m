From: "xilec" <xilec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Fri, 29 May 2026 22:29:02 +0000
Message-ID: <507754.c4580338557@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4580338557
X-GitHub-Login: xilec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philocalyst — a quick data point in favor of the current state of this PR: I built the package straight from the latest head (`10d9c53`) on **NixOS x86_64-linux**, with no extra patches or overrides:

```
nix build github:philocalyst/nixpkgs/10d9c5372a0a29b50ff19d9776af4ee93795c6ec#handy -L
```

It compiles cleanly with the `whisper-vulkan` feature and runs great — `ggml_vulkan` enumerates both GPUs (NVIDIA + RADV iGPU) and end-to-end transcription works. So on the current revision the Vulkan build is healthy here.

@jadeezomg — on the link failure: I think it's worth isolating it from your config. A couple of things:

- The toolchain that matters for the Vulkan shader build is **identical** on your reported rev (`0712eb9`) and on head: `shaderc` 2026.1, `gcc` 15.2.0, `cmake` 4.1.2, `vulkan-headers`/`spirv-headers`/`spirv-tools` all 1.4.341.0, plus the same `whisper-rs-sys 0.15.0`. So the bundled report's idea that the shaderc in this revision is too old to emit coopmat1 shaders doesn't seem to be it — glslc is the exact same version that builds fine for me and others here. (You already flagged the report as unverified, so just noting it to save anyone chasing a shaderc version bump.)
- You built via `inputs.handy.legacyPackages.…handy` + `overrideAttrs` inside a NixOS/home-manager config. Could you try building the **package directly**, outside your config, to rule out the composition/cache as a variable?
  ```
  nix build github:philocalyst/nixpkgs/10d9c5372a0a29b50ff19d9776af4ee93795c6ec#handy -L
  ```
  (i.e. the current head — `0712eb9` is a diverged older commit.)

If it still fails that way, the `*_cm1_*` undefined refs are most likely a non-deterministic hiccup in the bundled `ggml-vulkan` shader generation (`vulkan-shaders-gen` runs many `glslc` jobs in parallel; under memory pressure some can get killed, leaving those C arrays out while `ggml-vulkan.cpp` still references them). To pin it down, could you share:

- the full `nix log` of the failed `handy-*.drv`,
- the exact commit you built (a `git rev`, since the branch moves),
- and your machine's core count / RAM (to check whether the parallel shader build is hitting OOM).

Thanks for testing!
