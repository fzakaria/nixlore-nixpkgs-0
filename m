From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] libz: drop
Date: Thu, 03 Dec 2026 21:59:05 +0000
Message-ID: <597089.r6178586800@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089#pullrequestreview-6178586800
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

did not build every single one, but did look through all of them one-by-one. only one comment.

[don't need to bother reading these notes, i just wrote as i looked for myself]
- anydesk: no sources so i can't tell for real, but if we're linking minizip anyway, yeah it wants zlib
- bio-gappa: via its genesis submodule, explicitly asks for zlib https://github.com/lczech/genesis/blob/277292d4a4b2a081ef7ca4a8e813fdeb8b19e272/tools/cmake/IncludeZlib.cmake
- bolt-launcher: via its libspng submodule, explicitly asks for zlib https://github.com/randy408/libspng/blob/8dc9b966b52f08236bc678e3f1e8236e53c59240/CMakeLists.txt#L50
- bootc: [libz-sys](https://github.com/bootc-dev/bootc/blob/155f41fcefe2291a87ef41d901c62f609cf75d28/Cargo.lock#L2147), which is for madler (upstream) zlib or zlib-ng
- breseq: asks for zlib (and in fact a newer version than our libz, though still outdated) https://github.com/barricklab/breseq/blob/687fe1f4590df36b3aea3869dd9cee3e280b5bbb/configure.ac#L200
- cargo-bazel: see comment below
- cargo-preflight: [libz-sys](https://github.com/supinie/cargo-preflight/blob/ee31e49448bef636e78d8ff21dcddfa992f8e640/Cargo.lock#L921)
- cato-client: auto-patchelf just wants libz.so.1, so zlib seems right
- cocogitto: [libz-sys](https://github.com/cocogitto/cocogitto/blob/8cfddce66f6eece4e5f310565737cac030be8e63/Cargo.lock#L1036)
- fancy-cat: just asks for the libz library, and i see reference to zlib in the issue, so zlib seems fine https://github.com/freref/fancy-cat/blob/77a7ab6c953e2a43e6e02bd7c341dc157d5da4a9/build.zig#L33
- git-absorb: [libz-sys](https://github.com/tummychow/git-absorb/blob/debdcd28d9db2ac6b36205bda307b6693a6a91e7/Cargo.lock#L343)
- git-branchless: [libz-sys](https://github.com/arxanas/git-branchless/blob/425e7c52e3756e5fb00c4e3e0270fe90577b1ee8/Cargo.lock#L2309)
- git-chain: [libz-sys](https://github.com/dashed/git-chain/blob/7bf30f5db17a9aa0d32137d69d1d6ac3fc289d78/Cargo.lock#L301)
- git-cliff: [libz-sys](https://github.com/orhun/git-cliff/blob/863f6d922f52bb665db5bf680289a6fb727caa5e/Cargo.lock#L1861)
- gitrs: [libz-sys](https://github.com/mccurdyc/gitrs/blob/7a0dee01d6e33842968f588d68107be98570b443/Cargo.lock#L530)
- goverlay: afaik, the zlib dependency is courtesy of fpa/lazarus
- grayjay: needed via its special cef, which uses regular zlib
- grenedalf: via its genesis submodule, explicitly asks for zlib https://github.com/lczech/genesis/blob/f1a5fb82d4b59706e8dbf60d41d094b88022fc94/tools/cmake/IncludeZlib.cmake#L30
- harmonoid: fwict the binary we download just links to libz.so, which is probably just zlib
- igir: CURSED. source includes a vendored zlib 1.1.3. wtf. but it's madler, not sortix, so it still wants zlib. https://github.com/emmercm/igir/blob/a0bce1c0a33b25b344263a06612cff837b0d6ee9/addons/zlib-1.1.3/README.md?plain=1#L5
- inko: honestly kinda confused here, upstream explicitly uses zlib-rs instead of zlib(-ng), but oh well. it does indeed link to zlib correctly (and fails without). funnily enough, it was *already* having zlib propagated into its build inputs via llvm, i'm pretty sure. https://codeberg.org/inko-lang/inko/commit/dca3a540689436265fe6ebb909616b5479189c90
- ivm: same deal but w/e, i see no indication they want sortix libz instead of zlib
- libtorch-bin: they install zlib in their own ci https://github.com/pytorch/pytorch/blob/c801aee77b2b1e0ad8073c9026eabe738da436b2/.ci/docker/manywheel/Dockerfile_2_28#L11
- macaulay2: just looks for the libz library, with no indication of sortix https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/configure.ac#L1712
- magicq: deb just looks for a libz.so, so zlib
- memgraph: deb just looks for a libz.so, so zlib
- plasticscm-client-core: deb just looks for a libz.so, so zlib
- pokemmo: patchelf just seems to look for a libz.so, so zlib
- prometheus-ebpf-exporter: fwict, gets the dep from libbpfgo, which installs zlib in its ci https://github.com/aquasecurity/libbpfgo/blob/b7fb6687323bb092b8fc8e794653e5ddf36447c6/builder/prepare-ubuntu.sh#L95
- python3Packages.distutils_80: their own ci installs zlib https://github.com/pypa/distutils/blob/493fff0da6bef0626ddcfeada59d4dc2b5d52616/.github/workflows/main.yml#L101
- python3Packages.pcre2-py: as best i can tell, gets the dependency from its libpcre2 submodule, which asks for it explicitly: https://github.com/PCRE2Project/pcre2/blob/f454e231fe5006dd7ff8f4693fd2b8eb94333429/CMakeLists.txt#L151
- racket-minimal: asks for zlib explicitly https://github.com/racket/racket/blob/29f0abe11953d0b7c8d16db83f181cf29771ca86/racket/src/native-libs/build.rkt#L406
- saunafs: references zlib specifically https://github.com/leil-io/leilfs/blob/49584525cc4a8a55c853e18ec76c2fedaedf619a/CMakeLists.txt#L470
- smeagol: [libz-sys](https://github.com/AustinWise/smeagol/blob/defe9130e94dc155dbdea2f1e8114766beeac6c1/Cargo.lock#L1164)
- solana-agave: [libz-sys](https://github.com/anza-xyz/agave/blob/1e809a7adad6b413f70c3e2171ab7a89b4fa9e87/Cargo.lock#L4357)
- spatialite-tools: i see nothing explicit so probably just regular zlib?
- todesk: deb just looks for a libz.so, so zlib
- volatility2-bin: can't entirely tell but i don't see anything about sortix
- vscode-extensions.ms-dotnettools.csdevkit: closed source, but just looks for *a* libz.so
- vscode-extensions.ms-dotnettools.csharp: i thiiiink this is inherited from the dotnet runtime?
- plasticscm-client-gui: deb just looks for a libz.so, so zlib

so it seems like exactly none of these wanted sortix's libz specifically (and tbh, who would). some of these dependencies might be dead, i'm not certain, but this is definitely an improvement either way. yay!

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
