From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] balena-cli: fix darwin builds
Date: Sun, 23 Nov 2025 06:54:06 +0000
Message-ID: <464188.patch.94e7337e52b2@nixpkgs.nixlore.dev>
In-Reply-To: <464188@nixpkgs.nixlore.dev>
References: <464188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464188/commits/94e7337e52b23b3cc9e7a2f8d882f22a3da04c1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balena-cli/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
index 666b8c5f5f81..a6753400d877 100644
--- a/pkgs/by-name/ba/balena-cli/package.nix
+++ b/pkgs/by-name/ba/balena-cli/package.nix
@@ -8,7 +8,7 @@
   node-gyp,
   python3,
   udev,
-  cctools,
+  xcbuild,
 }:
 
 let
@@ -39,7 +39,7 @@ buildNpmPackage' rec {
     python3
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    cctools
+    xcbuild
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
@@ -49,7 +49,13 @@ buildNpmPackage' rec {
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
-  doInstallCheck = true;
+  # Disabled on Darwin due to:
+  #
+  # https://github.com/NixOS/nix/issues/5748
+  #
+  # No matter whether $TMP and $HOME point to real writable directories, the
+  # Darwin sandbox tries to use /var/empty and fails.
+  doInstallCheck = !stdenv.hostPlatform.isDarwin;
   versionCheckProgram = "${placeholder "out"}/bin/balena";
 
   meta = {
