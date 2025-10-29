From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.triton: 3.4.0 -> 3.5.0
Date: Wed, 29 Oct 2025 13:34:03 +0000
Message-ID: <455822.c3461553912@nixpkgs.nixlore.dev>
In-Reply-To: <455822@nixpkgs.nixlore.dev>
References: <455822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455822#issuecomment-3461553912
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SomeoneSerge any idea how to build `lld` from `triton-llvm`? It is required here: https://github.com/triton-lang/triton/blob/c3c476f357f1e9768ea4e45aa5c17528449ab9ef/third_party/amd/CMakeLists.txt#L6

Currently fails because of the mismatched `lld` (coming from the main `llvmPackages`) and `llvm` (i.e. `triton-llvm`):
```
CMake Error at /nix/store/7mim0xq6y45jvjiqy21wg2mbkj7lj8fs-lld-21.1.2-dev/lib/cmake/lld/LLDConfig.cmake:7 (find_package):
  Could not find a configuration file for package "LLVM" that exactly matches
  requested version "21.1.2".

  The following configuration files were considered but not accepted:

    /nix/store/qvfvimzav3wsjhx218bfsrzcy5gyzndl-triton-llvm-22.0.0-unstable-2025-07-15/lib/cmake/llvm/LLVMConfig.cmake, version: 22.0.0git

Call Stack (most recent call first):
  third_party/amd/CMakeLists.txt:6 (find_package)


-- Configuring incomplete, errors occurred!
```
