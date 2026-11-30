From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatweb: enable strictDeps, enable structuredAttrs, modernize
Date: Mon, 30 Nov 2026 14:54:00 +0000
Message-ID: <595604.patch.af40fae49a1f@nixpkgs.nixlore.dev>
In-Reply-To: <595604@nixpkgs.nixlore.dev>
References: <595604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595604/commits/af40fae49a1fd311f187d68712115cd3dc4ca8bd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatweb/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wh/whatweb/package.nix b/pkgs/by-name/wh/whatweb/package.nix
index 6b82e6cda43d..8402e103339b 100644
--- a/pkgs/by-name/wh/whatweb/package.nix
+++ b/pkgs/by-name/wh/whatweb/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   bundlerEnv,
+  bashNonInteractive,
   ruby_3_4,
   versionCheckHook,
   withMongo ? false,
@@ -58,21 +59,26 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "urbanadventurer";
     repo = "whatweb";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-0oU3DAAwJRGUrrzxZUm8TZ1dlsufzTlonkgdVYsh4mQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0oU3DAAwJRGUrrzxZUm8TZ1dlsufzTlonkgdVYsh4mQ=";
   };
 
   prePatch = ''
     substituteInPlace Makefile \
-      --replace "/usr/local" "$out" \
-      --replace "/usr" "$out" \
-      --replace "bundle install" "echo 'Skipping bundle install in nix build'"
+      --replace-fail "/usr/local" "$out" \
+      --replace-fail "/usr" "$out" \
+      --replace-fail "bundle install" "echo 'Skipping bundle install in nix build'"
   '';
 
-  buildInputs = [ gems ];
+  buildInputs = [
+    bashNonInteractive
+    gems
+  ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  strictDeps = true;
+
   installPhase = ''
     runHook preInstall
 
@@ -96,6 +102,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Next generation web scanner";
     longDescription = ''
