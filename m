From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] openafs: Avoid `with`
Date: Thu, 03 Dec 2026 21:05:35 +0000
Message-ID: <597211.patch.e759739b2f6d@nixpkgs.nixlore.dev>
In-Reply-To: <597211@nixpkgs.nixlore.dev>
References: <597211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597211/commits/e759739b2f6d06f49c0596230cec982b5d136bbd
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/op/openafs/module.nix  | 6 +++---
 pkgs/by-name/op/openafs/package.nix | 5 +++--
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openafs/module.nix b/pkgs/by-name/op/openafs/module.nix
index b64d4688c274..3b761791c7f4 100644
--- a/pkgs/by-name/op/openafs/module.nix
+++ b/pkgs/by-name/op/openafs/module.nix
@@ -67,9 +67,9 @@ stdenv.mkDerivation {
     homepage = "https://www.openafs.org";
     license = lib.licenses.ipl10;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      andersk
-      spacefrogg
+    maintainers = [
+      lib.maintainers.andersk
+      lib.maintainers.spacefrogg
     ];
   };
 }
diff --git a/pkgs/by-name/op/openafs/package.nix b/pkgs/by-name/op/openafs/package.nix
index 76f915356a7c..d056fd12e559 100644
--- a/pkgs/by-name/op/openafs/package.nix
+++ b/pkgs/by-name/op/openafs/package.nix
@@ -24,8 +24,9 @@
   tsm-client, # Tivoli Storage Manager Backup Client from IBM
 }:
 
-with (import ./srcs.nix { inherit fetchurl; });
-
+let
+  inherit (import ./srcs.nix { inherit fetchurl; }) version srcs;
+in
 stdenv.mkDerivation {
   pname = "openafs";
   inherit version;
