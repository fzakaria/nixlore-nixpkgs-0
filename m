From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] honey-home: fix on darwin
Date: Sat, 21 Mar 2026 07:44:48 +0000
Message-ID: <501873.patch.2f2e92440bfb@nixpkgs.nixlore.dev>
In-Reply-To: <501873@nixpkgs.nixlore.dev>
References: <501873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501873/commits/2f2e92440bfbb4544f47abf85d236b7e8c8ecc6b
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/honey-home/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ho/honey-home/package.nix b/pkgs/by-name/ho/honey-home/package.nix
index 5039bc0dba10..709031683399 100644
--- a/pkgs/by-name/ho/honey-home/package.nix
+++ b/pkgs/by-name/ho/honey-home/package.nix
@@ -27,10 +27,12 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-m8dyCoudTJDfP0KGcoA0Xj5LmRwN/8YOfEwiwCa8sOE=";
       fetchSubmodules = true;
     }).overrideAttrs
-      (_: {
-        GIT_CONFIG_COUNT = 1;
-        GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
-        GIT_CONFIG_VALUE_0 = "git@github.com:";
+      (oldAttrs: {
+        env = oldAttrs.env or { } // {
+          GIT_CONFIG_COUNT = 1;
+          GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
+          GIT_CONFIG_VALUE_0 = "git@github.com:";
+        };
       });
 
   patches = [
@@ -75,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     zip -9 -r honey-home.love ./*
     strip-nondeterminism --type zip honey-home.love
     install -Dm444 -t $out/share/games/lovegames/ honey-home.love
-    makeWrapper ${love}/bin/love $out/bin/honey-home \
+    makeWrapper ${lib.getExe love} $out/bin/honey-home \
       --add-flags $out/share/games/lovegames/honey-home.love
     runHook postInstall
   '';
