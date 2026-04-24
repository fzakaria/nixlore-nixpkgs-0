From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reposilite: move plugins to passthru
Date: Fri, 24 Apr 2026 16:31:06 +0000
Message-ID: <513119.patch.645230389e14@nixpkgs.nixlore.dev>
In-Reply-To: <513119@nixpkgs.nixlore.dev>
References: <513119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513119/commits/645230389e1460894cd3c3ae1168a46e786fabad
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This refactors the `reposilitePlugins` scope out of the global `pkgs`
namespace and into `reposilite.passthru.plugins`.

- Wraps passthru plugins in `recurseIntoAttrs` for discoverability
- Updates the NixOS module examples and integration tests
- Adds a backward compatibility alias in `aliases.nix`
---
 nixos/modules/services/web-apps/reposilite.nix | 2 +-
 nixos/tests/reposilite.nix                     | 2 +-
 pkgs/by-name/re/reposilite/package.nix         | 2 ++
 pkgs/top-level/aliases.nix                     | 1 +
 pkgs/top-level/all-packages.nix                | 2 --
 5 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/reposilite.nix b/nixos/modules/services/web-apps/reposilite.nix
index d26034fc90ac..785d7be1e094 100644
--- a/nixos/modules/services/web-apps/reposilite.nix
+++ b/nixos/modules/services/web-apps/reposilite.nix
@@ -272,7 +272,7 @@ in
         List of plugins to add to Reposilite.
       '';
       default = [ ];
-      example = "with reposilitePlugins; [ checksum groovy ]";
+      example = "with pkgs.reposilite.plugins; [ checksum groovy ]";
     };
 
     database = lib.mkOption {
diff --git a/nixos/tests/reposilite.nix b/nixos/tests/reposilite.nix
index f66a95b47a1d..2615e0a379ec 100644
--- a/nixos/tests/reposilite.nix
+++ b/nixos/tests/reposilite.nix
@@ -20,7 +20,7 @@
 
           reposilite = {
             enable = true;
-            plugins = with pkgs.reposilitePlugins; [
+            plugins = with pkgs.reposilite.plugins; [
               checksum
               groovy
             ];
diff --git a/pkgs/by-name/re/reposilite/package.nix b/pkgs/by-name/re/reposilite/package.nix
index 46de85e51b36..5ff3d262b9e1 100644
--- a/pkgs/by-name/re/reposilite/package.nix
+++ b/pkgs/by-name/re/reposilite/package.nix
@@ -6,6 +6,7 @@
   linkFarm,
   makeWrapper,
   nixosTests,
+  callPackage,
   plugins ? [ ],
 }:
 let
@@ -45,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = nixosTests.reposilite;
     updateScript = ./update.sh;
+    plugins = lib.recurseIntoAttrs (callPackage ./plugins.nix { });
   };
 
   meta = {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 71ee1c23243e..cb93fe398d33 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1760,6 +1760,7 @@ mapAliases {
   redshift-plasma-applet = throw "'redshift-plasma-applet' has been removed as it is obsolete and lacks maintenance upstream."; # Added 2025-11-09
   reiserfsprogs = throw "'reiserfsprogs' has been removed as ReiserFS has not been actively maintained for many years."; # Added 2025-11-13
   remotebox = throw "remotebox has been removed because it was unmaintained and broken for a long time"; # Added 2025-09-11
+  reposilitePlugins = reposilite.plugins; # Added 2026-04-24
   resp-app = throw "'resp-app' has been replaced by 'redisinsight'"; # Added 2025-12-17
   responsively-app = throw "'responsively-app' has been removed due to lack of maintenance upstream."; # Added 2025-06-25
   retroarchBare = throw "'retroarchBare' has been renamed to/replaced by 'retroarch-bare'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca575294d8bc..5aec2c9c7dad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7277,8 +7277,6 @@ with pkgs;
     useQt6 = true;
   };
 
-  reposilitePlugins = recurseIntoAttrs (callPackage ../by-name/re/reposilite/plugins.nix { });
-
   rocksdb_9_10 = rocksdb.overrideAttrs rec {
     pname = "rocksdb";
     version = "9.10.0";
