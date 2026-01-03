From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-editor: 29.4.0 -> 29.6.0
Date: Sat, 03 Jan 2026 22:19:35 +0000
Message-ID: <476678.c3707407891@nixpkgs.nixlore.dev>
In-Reply-To: <476678@nixpkgs.nixlore.dev>
References: <476678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476678#issuecomment-3707407891
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the following when compiling with `withWhisper`
```
/nix/store/cl88v2m1y5q3k6jlkq5jjf73nmfgl1px-binutils-2.44/bin/ld: cannot find -lggml-cpu: No such file or directory
```

Here are the files of `whisper-cpp` on `x86_64-linux`:
```
$ dir -R
.:
bin  include  lib

./bin:
libggml-cpu-alderlake.so  libggml-cpu-icelake.so      libggml-cpu-sapphirerapids.so  libggml-cpu-sse42.so  vad-speech-segments	whisper-cli	 whisper-cpp-download-ggml-model  whisper-server  whisper-talk-llama
libggml-cpu-haswell.so	  libggml-cpu-sandybridge.so  libggml-cpu-skylakex.so	     libggml-cpu-x64.so    whisper-bench	whisper-command  whisper-quantize		  whisper-stream

./include:
ggml-alloc.h  ggml-backend.h  ggml-blas.h  ggml-cann.h	ggml-cpp.h  ggml-cpu.h	ggml-cuda.h  ggml.h  ggml-metal.h  ggml-opt.h  ggml-rpc.h  ggml-sycl.h	ggml-vulkan.h  ggml-webgpu.h  gguf.h  whisper.h

./lib:
cmake  libggml-base.so	libggml.so  libwhisper.so  libwhisper.so.1  libwhisper.so.1.8.2  pkgconfig

./lib/cmake:
ggml  whisper

./lib/cmake/ggml:
ggml-config.cmake  ggml-version.cmake

./lib/cmake/whisper:
whisper-config.cmake  whisper-version.cmake

./lib/pkgconfig:
whisper.pc
```

And here are the files of `whisper-cpp` on `aarch64-linux`:

```
dir -R
.:
bin  include  lib

./bin:
vad-speech-segments  whisper-bench  whisper-cli  whisper-command  whisper-cpp-download-ggml-model  whisper-quantize  whisper-server  whisper-stream  whisper-talk-llama

./include:
ggml-alloc.h  ggml-backend.h  ggml-blas.h  ggml-cann.h	ggml-cpp.h  ggml-cpu.h	ggml-cuda.h  ggml.h  ggml-metal.h  ggml-opt.h  ggml-rpc.h  ggml-sycl.h	ggml-vulkan.h  ggml-webgpu.h  gguf.h  whisper.h

./lib:
cmake  libggml-base.so	libggml-cpu.so	libggml.so  libwhisper.so  libwhisper.so.1  libwhisper.so.1.8.2  pkgconfig

./lib/cmake:
ggml  whisper

./lib/cmake/ggml:
ggml-config.cmake  ggml-version.cmake

./lib/cmake/whisper:
whisper-config.cmake  whisper-version.cmake

./lib/pkgconfig:
whisper.pc
```

these are pretty different

maybe this is the difference:
https://github.com/NixOS/nixpkgs/blob/63e2e276b89540dcb1cc09ac2b13c3ba1ce1a491/pkgs/by-name/wh/whisper-cpp/package.nix#L133-L136

I got no idea how these libraries even work, so I won't really be able to help much more.
