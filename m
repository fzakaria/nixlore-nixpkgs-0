From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: Split output derivation
Date: Sat, 07 Nov 2026 16:30:43 +0000
Message-ID: <577522.c6709875923@nixpkgs.nixlore.dev>
In-Reply-To: <577522@nixpkgs.nixlore.dev>
References: <577522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577522#issuecomment-6709875923
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks `rocmPackages.rdc` with the following error:

```
rdc> Install the project...
rdc> /nix/store/9xdayymn5yh1c98hg12d13d3ir0sxd4x-cmake-4.4.4/bin/cmake -P cmake_install.cmake
rdc> -- Install configuration: "Release"
rdc> CMake Error at cmake_install.cmake:62 (file):
rdc>   file INSTALL cannot find
rdc>   "/nix/store/ny4qbhbr6j0kqdk2xil6b36928cnc1qr-grpc-1.84.1/include": No such
rdc>   file or directory.
```

With a fix of: 
```diff
-    "-DGRPC_ROOT=${grpc}"
+    "-DGRPC_ROOT=${grpc.dev}"
```
