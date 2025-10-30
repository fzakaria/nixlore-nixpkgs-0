From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: Only build OpenCL stuff on platforms where it works, fix build on ppc64
Date: Thu, 30 Oct 2025 11:26:50 +0000
Message-ID: <456839.rc2477684513@nixpkgs.nixlore.dev>
In-Reply-To: <456839.rc2477004925@nixpkgs.nixlore.dev>
References: <456839@nixpkgs.nixlore.dev> <456839.rc2477004925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456839#discussion_r2477684513
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -68,20 +69,27 @@
>      "vc4" # Broadcom VC4 (Raspberry Pi 0-3)
>      "virgl" # QEMU virtualized GPU (aka VirGL)
>      "zink" # generic OpenGL over Vulkan, experimental
> +  ]
> +  ++ lib.optionals withOpenCL [
> +    "asahi" # Apple AGX

See links in the OP.

In `meson.build`, there is a list called `with_driver_using_cl` that checks for the drivers put behind the `withOpenCL` optionals here, and requires `libclc` & co when any of them is enabled.

This makes mesa compile & run `mesa_clc` during the build to generate some OpenCL SPIR-V files (as SPIRV-LLVM-Translator labels them) for these drivers. Which fails, because somewhere in this mess (likely SPIRV-LLVM-Translator itself) are some endianness bugs:
```
[426/5051] Generating src/asahi/libagx/libagx.spv with a custom command
FAILED: [code=1] src/asahi/libagx/libagx.spv 
/build/source/build/src/compiler/clc/mesa_clc -o src/asahi/libagx/libagx.spv --depfile src/asahi/libagx/libagx_shaders.h.d ../src/asahi/libagx/compression.cl ../src/asahi/libagx/copy.cl ../src/asahi/libagx/draws.cl ../src/asahi/libagx/geometry.cl ../src/asahi/libagx/query.cl ../src/asahi/libagx/tessellation.cl ../src/asahi/libagx/tessellator.cl ../src/asahi/libagx/texture.cl ../src/asahi/libagx/helper.cl -- -I/build/source/include -I/build/source/src/compiler/libcl -I/build/source/src/asahi/libagx/. -I/build/source/src/asahi/libagx/../../ -I/build/source/src/asahi/libagx/shaders -I/build/source/build/src/asahi/libagx/../genxml -fmacro-prefix-map=../= -cl-std=cl2.0 -D__OPENCL_VERSION__=200 -DHAVE___BUILTIN_FFS -DHAVE___BUILTIN_CLZ
(file=input,line=0,column=0,index=7): Invalid extended instruction import 'nepOs.LC'
(file=input,line=0,column=0,index=0): Failed to build module 1 out of 9.
```
(`nepOs.LC` is supposed to be `OpenCL.std`)
