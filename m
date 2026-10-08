From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: fix build against CUDA 13.3+
Date: Thu, 08 Oct 2026 22:32:18 +0000
Message-ID: <568676.c6070379432@nixpkgs.nixlore.dev>
In-Reply-To: <568676@nixpkgs.nixlore.dev>
References: <568676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568676#issuecomment-6070379432
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still failing for me:

```
opencv> /build/source/opencv_contrib/videostab/src/cuda/global_motion.cu(66): error: namespace "thrust" has no member "make_tuple"
opencv>       return (int)(thrust::remove_if(thrust::make_zip_iterator(thrust::make_tuple(dpoints0, dpoints1)),
opencv>                                                                        ^
opencv>
opencv> /build/source/opencv_contrib/videostab/src/cuda/global_motion.cu(67): error: namespace "thrust" has no member "make_tuple"
opencv>                                thrust::make_zip_iterator(thrust::make_tuple(dpoints0 + N, dpoints1 + N)),
opencv>                                                                  ^
opencv>
opencv> /build/source/opencv_contrib/videostab/src/cuda/global_motion.cu(69): error: identifier "make_tuple" is undefined
opencv>              - thrust::make_zip_iterator(make_tuple(dpoints0, dpoints1)));
opencv>                                          ^
opencv>
opencv> 3 errors detected in the compilation of "/build/source/opencv_contrib/videostab/src/cuda/global_motion.cu".
opencv> CMake Error at cuda_compile_1_generated_global_motion.cu.o.Release.cmake:278 (message):
opencv>   Error generating file
opencv>   /build/source/build/modules/videostab/CMakeFiles/cuda_compile_1.dir/src/cuda/./cuda_compile_1_generated_global_motion.cu.o
opencv>
opencv>
opencv> make[2]: *** [modules/videostab/CMakeFiles/opencv_videostab.dir/build.make:77: modules/videostab/CMakeFiles/cuda_compile_1.dir/src/cuda/cuda_compi
le_1_generated_global_motion.cu.o] Error 1
opencv> make[1]: *** [CMakeFiles/Makefile2:10420: modules/videostab/CMakeFiles/opencv_videostab.dir/all] Error 2
```

I am building OpenCV with:

- `enablePython = true`
- Python 3.14 as its Python, though I don't think it even gets to the point where it would build the Python bindings?
- `nixpkgs.config.cudaSupport = true`
- `nixpkgs.config.cudaCapabilities = ["8.6"]`
- `nixpkgs.config.cudaForwardCompat = false`

I'll try generate an exact `nix build` command pinned to a nixpkgs commet + overrides.
