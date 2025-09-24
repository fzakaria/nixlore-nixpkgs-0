From: "gammieduncan" <gammieduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Wed, 24 Sep 2025 15:52:05 +0000
Message-ID: <442479.c3329609124@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#issuecomment-3329609124
X-GitHub-Login: gammieduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry I wasn't being clear, I meant the packages that rely on the environment variable (`os.environ["cmakeFlags"]`) rather than on the bash list

Thanks for the clarification, and good point re: callers that read os.environ["cmakeFlags"].

So in the merged state we only moved the two CUDA-specific flags to the array:

- -DCUDAToolkit_ROOT=…
- -DCUDAToolkit_INCLUDE_DIR=…

we still export the underlying environment variables:

- CUDAToolkit_ROOT via addToSearchPathWithCustomDelimiter ";" CUDAToolkit_ROOT "$path"
- CUDAToolkit_INCLUDE_DIR via addToSearchPathWithCustomDelimiter ";" CUDAToolkit_INCLUDE_DIR "$path/include"

CMake/FindCUDAToolkit can discover CUDA via standard search (CMAKE_PREFIX_PATH from buildInputs) and often also via CUDAToolkit_ROOT/CUDA_PATH if consulted. The array-based -DCUDAToolkit_* flags are still passed by the standard builder, so typical builds are unaffected. We made this change to avoid the ; foot-gun when some callers run cmake $cmakeFlags unquoted (for example, pkgs/build-support/testers/hasCmakeConfigModules/tester.nix).

The only way this would regress is if a package specifically depends on those two -D flags being present in the env string and ignores standard discovery/env roots. I’m not aware of such a case in nixpkgs right now (I had touched vllm earlier but reverted before merge). But if you have a concrete example, I’m happy to:

1. add a small, targeted compatibility shim for that package, or
2. patch it to rely on the env root/standard discovery instead.

Longer term I’m +1 on your idea to provide a canonicalized, externalized view of the CMake flags (NL/JSON) for Python builds. I can spin that into a follow-up PR so we don’t block the CUDA fix.
