From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] openafs: Avoid `with`
Date: Sun, 06 Dec 2026 22:05:16 +0000
Message-ID: <598486.patch.63e378b83a88@nixpkgs.nixlore.dev>
In-Reply-To: <598486@nixpkgs.nixlore.dev>
References: <598486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598486/commits/63e378b83a887f91f979ae482e6f6c70bd8104fd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit e759739b2f6d06f49c0596230cec982b5d136bbd)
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
