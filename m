From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama-cuda
Date: Fri, 24 Jul 2026 23:41:28 +0000
Message-ID: <545286.c5075603222@nixpkgs.nixlore.dev>
In-Reply-To: <545286@nixpkgs.nixlore.dev>
References: <545286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545286#issuecomment-5075603222
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TwoUnderscorez you can fix this temporarily in your configs with a local override:
```
ollama-cuda = prev.ollama-cuda.overrideAttrs (old: {
    preBuild = ''
      unset CUDAToolkit_ROOT
    '' + old.preBuild;
  });
```
It's an issue with the cuda packaging tools that broke with a change in cmake, but unsetting that var fixes it by forcing cmake to check PATH for the missing nvcc, which you can see in the logs you posted is the issue:
> -- Could not find `nvcc` executable in path specified by environment variable CUDAToolkit_ROOT=/nix/store/fw4rwa76d...
CMake Error at /build/llama-cpp-src/ggml/src/ggml-cuda/CMakeLists.txt:268 (message):
  CUDA Toolkit not found

More context on the fix in my comment here if you're interested https://github.com/NixOS/nixpkgs/issues/544701#issuecomment-5075512403
