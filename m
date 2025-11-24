From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] cryptsetup: add update script
Date: Mon, 24 Nov 2025 19:05:47 +0000
Message-ID: <464656.patch.31f2c4c46e74@nixpkgs.nixlore.dev>
In-Reply-To: <464656@nixpkgs.nixlore.dev>
References: <464656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464656/commits/31f2c4c46e7407993109b963c56244010882dc55
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cryptsetup/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
index 5ab95727c063..168dd6e1618f 100644
--- a/pkgs/by-name/cr/cryptsetup/package.nix
+++ b/pkgs/by-name/cr/cryptsetup/package.nix
@@ -21,6 +21,7 @@
   # the bare NixOS build hash independent of changes to the ruby ecosystem,
   # saving mass-rebuilds.
   rebuildMan ? false,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -96,6 +97,11 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = !stdenv.hostPlatform.isMusl;
 
   passthru = {
+    updateScript = gitUpdater {
+      url = "https://gitlab.com/cryptsetup/cryptsetup.git";
+      rev-prefix = "v";
+      ignoredVersions = "(-rc).*";
+    };
     tests = {
       nixos = lib.optionalAttrs stdenv.hostPlatform.isLinux (
         lib.recurseIntoAttrs (
