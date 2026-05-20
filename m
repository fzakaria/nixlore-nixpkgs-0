From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gcsfs: remove optional-dependencies.gcsfuse
Date: Wed, 20 May 2026 19:15:39 +0000
Message-ID: <522342.patch.a400a3cd422e@nixpkgs.nixlore.dev>
In-Reply-To: <522342@nixpkgs.nixlore.dev>
References: <522342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522342/commits/a400a3cd422ee462ae38ec2e19e28f841bcacc55
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It requires fusepy which depends on fuse2 and is thus being removed.
---
 pkgs/development/python-modules/gcsfs/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/gcsfs/default.nix b/pkgs/development/python-modules/gcsfs/default.nix
index 1a81e2556ec7..acf2fa113b6c 100644
--- a/pkgs/development/python-modules/gcsfs/default.nix
+++ b/pkgs/development/python-modules/gcsfs/default.nix
@@ -17,7 +17,6 @@
   requests,
 
   # optional-dependencies
-  fusepy,
   crcmod,
 }:
 
@@ -50,7 +49,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   optional-dependencies = {
-    gcsfuse = [ fusepy ];
     crc = [ crcmod ];
   };
 
