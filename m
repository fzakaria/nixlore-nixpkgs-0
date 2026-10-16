From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/iotop: build failure at ensure-wrapper-integrity
Date: Fri, 16 Oct 2026 22:17:08 +0000
Message-ID: <574638.c6225754057@nixpkgs.nixlore.dev>
In-Reply-To: <574638@nixpkgs.nixlore.dev>
References: <574638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574638#issuecomment-6225754057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix works for me:
```patch
commit cd8054935c6537d9c6a7c1c4163c048b7ffee9f6
Author: Sandro Jäckel <sandro.jaeckel@gmail.com>
Date:   Fri, 16 Oct 2026 22:54:04 +0200

    iotop: use makeBinaryWrapper to fix usage in security.wrappers

diff --git a/pkgs/by-name/io/iotop/package.nix b/pkgs/by-name/io/iotop/package.nix
index c82d3138064b..95a5ac60bfd9 100644
--- a/pkgs/by-name/io/iotop/package.nix
+++ b/pkgs/by-name/io/iotop/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchurl,
+  makeBinaryWrapper,
   python3Packages,
   fetchpatch,
 }:
@@ -22,6 +23,8 @@
     })
   ];

+  nativeBuildInputs = [ makeBinaryWrapper ];
+
   build-system = [ python3Packages.setuptools ];

   doCheck = false;
```
