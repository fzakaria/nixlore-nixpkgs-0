From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: 0.10.1.1 -> 0.10.2
Date: Thu, 02 Oct 2025 09:44:38 +0000
Message-ID: <447722.c3360192110@nixpkgs.nixlore.dev>
In-Reply-To: <447722@nixpkgs.nixlore.dev>
References: <447722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447722#issuecomment-3360192110
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually getting a build failure when building the package with CUDA support. [See this link for more details and logs](https://nixbuild.net/builds/4558217?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxD5BSINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgroOn0wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEImblgISJAgAEiCrSWyAMb6tyxfRXR6_Z2S9yysAyIC2mhXDiZQLj9_UxBpAkAFTsjXhPl9S6Som3sNHu165i9VXiiS2bwcDn_kAJla-zsQPC2C5lYBqXSMfir4wjriEWGZHa2WsV-fA7TctCiIiCiCmkN6zqk-Wpj2PTChs3KTZvK_iuhGCTWObgklGlSjIjA==).

Relevant lines from failed build log:
```console
-- FlashMLA is available at /nix/store/ab1x9ra2sc9k9r2nxsrhhcm0izncxbsz-flashmla-1.0.0
-- Build type: RelWithDebInfo
-- Target device: cuda
-- Found Python: /nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13 (found version "3.13.7") found components: Interpreter Development.Module Development.SABIModule
CMake Warning at /nix/store/s9xqh0qzpk19hx5n0i52r2rf2fpxhw9a-vllm-flash-attn-2.7.4.post1/CMakeLists.txt:75 (message):
  Pytorch version 2.4.0 expected for CUDA build, saw 2.8.0 instead.


-- CUDA target architectures: 7.5;8.0;8.6;8.9;9.0;10.0;12.0
-- CUDA supported target architectures: 8.0;8.6;8.9;9.0;10.0;12.0
-- FA2_ARCHS: 8.0+PTX
-- FA3_ARCHS: 9.0a;8.0
-- vllm-flash-attn is available at /nix/store/s9xqh0qzpk19hx5n0i52r2rf2fpxhw9a-vllm-flash-attn-2.7.4.post1
-- Configuring done (28.7s)
CMake Error at /nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/share/cmake-3.31/Modules/FindPython/Support.cmake:4240 (add_library):
  Cannot find source file:

    /nix/store/ab1x9ra2sc9k9r2nxsrhhcm0izncxbsz-flashmla-1.0.0/csrc/kernels_fp8/flash_fwd_mla_fp8_sm90.cu
Call Stack (most recent call first):
  /nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/share/cmake-3.31/Modules/FindPython.cmake:692 (__Python_add_library)
  cmake/utils.cmake:462 (Python_add_library)
  cmake/external_projects/flashmla.cmake:53 (define_gpu_extension_target)
  CMakeLists.txt:942 (include)


CMake Error at /nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/share/cmake-3.31/Modules/FindPython/Support.cmake:4240 (add_library):
  No SOURCES given to target: _flashmla_C
Call Stack (most recent call first):
  /nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/share/cmake-3.31/Modules/FindPython.cmake:692 (__Python_add_library)
  cmake/utils.cmake:462 (Python_add_library)
  cmake/external_projects/flashmla.cmake:53 (define_gpu_extension_target)
  CMakeLists.txt:942 (include)


CMake Generate step failed.  Build files cannot be regenerated correctly.
```
