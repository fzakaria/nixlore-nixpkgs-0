From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Sat, 27 Sep 2025 00:57:37 +0000
Message-ID: <442479.c3340906182@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#issuecomment-3340906182
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CMake/FindCUDAToolkit can discover CUDA via standard search (CMAKE_PREFIX_PATH from buildInputs) 

IIRC no they can only be discovered via `CUDAToolkit_ROOT`. However, I think already in https://github.com/NixOS/nixpkgs/pull/233581/files I had this (mis)conception that the usage of `CUDAToolkit_ROOT` as an environment variable was deprecated in favour of the CMake `-D` option, and looking at the docs right now that doesn't seem to be the case. Maybe we should completely delete the env hook extending `cmakeFlags{,Array}`?
