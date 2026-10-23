From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: Split output derivation
Date: Fri, 23 Oct 2026 19:09:16 +0000
Message-ID: <577522.r5633250045@nixpkgs.nixlore.dev>
In-Reply-To: <577522@nixpkgs.nixlore.dev>
References: <577522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577522#pullrequestreview-5633250045
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like the cmake package config files will need to be fixed up to point to the correct split outputs. Seeing some downstream failures due to this, e.g. this one in google-cloud-cpp:
```
CMake Error at /nix/store/gndkf551znp9z7br1p6j9idkxxq244zp-grpc-1.84.0-dev/lib/cmake/grpc/gRPCTargets.cmake:301 (message):
  The imported target "gRPC::address_sorting" references the file

     "/nix/store/gndkf551znp9z7br1p6j9idkxxq244zp-grpc-1.84.0-dev/lib/libaddress_sorting.so.56.0.0"

  but this file does not exist.  Possible reasons include:

  * The file was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and contained

     "/nix/store/gndkf551znp9z7br1p6j9idkxxq244zp-grpc-1.84.0-dev/lib/cmake/grpc/gRPCTargets.cmake"

  but not all the files it references.

Call Stack (most recent call first):
  /nix/store/gndkf551znp9z7br1p6j9idkxxq244zp-grpc-1.84.0-dev/lib/cmake/grpc/gRPCConfig.cmake:25 (include)
  cmake/FindgRPC.cmake:112 (find_package)
  CMakeLists.txt:223 (find_package)
```
