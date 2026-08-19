From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.licenses: mark `vol-sl` as unfree
Date: Wed, 19 Aug 2026 09:21:46 +0000
Message-ID: <554235.patch.2cd094f44e2d@nixpkgs.nixlore.dev>
In-Reply-To: <554235@nixpkgs.nixlore.dev>
References: <554235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554235/commits/2cd094f44e2d6338e45fafefc939b19e1503a4e6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to pass Debian's `The Desert Island test` and `The Dissident test`
---
 lib/licenses/licenses.nix        | 2 ++
 pkgs/top-level/cuda-packages.nix | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 3a02b94830a1..892ade3cff5b 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1643,6 +1643,8 @@ lib.mapAttrs mkLicense (
     vol-sl = {
       fullName = "Volatility Software License, Version 1.0";
       url = "https://www.volatilityfoundation.org/license/vsl-v1.0";
+      free = false;
+      redistributable = true;
     };
 
     vsl10 = {
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index b4917064e50f..9b2664e494e6 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -3,7 +3,7 @@
   callPackage,
   config,
   lib,
-  }:
+}:
 let
   mkCudaPackages =
     manifestVersions:
