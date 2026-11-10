From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] libselinux: fix updateScript
Date: Tue, 10 Nov 2026 05:35:14 +0000
Message-ID: <585926.patch.b95c1d927c04@nixpkgs.nixlore.dev>
In-Reply-To: <585926@nixpkgs.nixlore.dev>
References: <585926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585926/commits/b95c1d927c0493a69f9867f065489c9618f25220
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/li/libselinux/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index 626bde10a4ba..9615d7a588d4 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -10,7 +10,7 @@
   python3 ? null,
   python3Packages ? null,
   fts,
-  nix-update-script,
+  gitUpdater,
 }:
 
 assert enablePython -> swig != null && python3 != null && !stdenv.hostPlatform.isStatic;
@@ -118,11 +118,10 @@ stdenv.mkDerivation (finalAttrs: {
     popd
   '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "^([0-9\\.]+)$"
-    ];
+  passthru.updateScript = gitUpdater {
+    url = "https://github.com/SELinuxProject/selinux";
+    # Skips release candidates and the date tags of old releases
+    allowedVersions = "^[0-9]+\\.[0-9]+(\\.[0-9]+)?$";
   };
 
   meta = removeAttrs libsepol.meta [ "outputsToInstall" ] // {
