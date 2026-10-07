From: =?utf-8?q?Cl=C3=A9ment_DOUIN?= <clement.douin@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] himalaya: 2.1.0 -> 2.2.1
Date: Wed, 07 Oct 2026 13:39:55 +0000
Message-ID: <571321.patch.d89f987be9ca@nixpkgs.nixlore.dev>
In-Reply-To: <571321@nixpkgs.nixlore.dev>
References: <571321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571321/commits/d89f987be9ca12a6c615a84f979aeee494463e60
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/himalaya/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/hi/himalaya/package.nix b/pkgs/by-name/hi/himalaya/package.nix
index 94bb988dd0bf..3185b5b3297f 100644
--- a/pkgs/by-name/hi/himalaya/package.nix
+++ b/pkgs/by-name/hi/himalaya/package.nix
@@ -23,14 +23,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit buildFeatures buildNoDefaultFeatures;
 
   pname = "himalaya";
-  version = "2.1.0";
-  cargoHash = "sha256-aBNgXnAjyNYe3FHQ5GhHek5OMWyc3+6h/CIg9qXejYU=";
+  version = "2.2.1";
+  cargoHash = "sha256-KDsvF8wHMIEw+rjBJpUTgX6QIhcCMVjLWcPWklpxG3Q=";
 
   src = fetchFromGitHub {
     owner = "pimalaya";
     repo = "himalaya";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m+eJqHJ9tTHP6dqHyjDxe/fexoEX736Qs8KcrnCqku8=";
+    hash = "sha256-fYspChAGb0PLdsgP5GViAwp4NdmDXDyait0mpqIkGfQ=";
   };
 
   # openssl should not be provided by vendors, not even on windows
@@ -54,8 +54,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ''
       mkdir -p $out/share/{completions,man,schemas}
       ${exe} completion -d "$out"/share/completions bash elvish fish powershell zsh
-      ${exe} manual "$out"/share/man
-      ${exe} json-schema "$out"/share/schemas
+      ${exe} manual -d "$out"/share/man
+      ${exe} json-schema -d "$out"/share/schemas
     ''
     + lib.optionalString installManPages ''
       installManPage "$out"/share/man/*
