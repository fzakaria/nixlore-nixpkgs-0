From: =?utf-8?q?Cl=C3=A9ment_DOUIN?= <clement.douin@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] himalaya: 2.0.0 -> 2.1.0
Date: Sun, 16 Aug 2026 20:15:45 +0000
Message-ID: <553426.patch.4651ef36a46c@nixpkgs.nixlore.dev>
In-Reply-To: <553426@nixpkgs.nixlore.dev>
References: <553426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553426/commits/4651ef36a46c31c37ee346ebceb54f211ade2a03
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/himalaya/package.nix | 62 ++++++++++++++--------------
 1 file changed, 30 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/hi/himalaya/package.nix b/pkgs/by-name/hi/himalaya/package.nix
index 8229f6e2bdda..94bb988dd0bf 100644
--- a/pkgs/by-name/hi/himalaya/package.nix
+++ b/pkgs/by-name/hi/himalaya/package.nix
@@ -14,32 +14,26 @@
 }:
 
 let
-  version = "2.0.0";
-  hash = "sha256-rOCMjJV0lFSIlvstkSMqGwXKDZsBkWtTYhvXpA73ucA=";
-  cargoHash = "sha256-ppZYlGWNS5lXQZNt7RcwJIvU5jp07cXhEpmFJ9UtxRE=";
-
-  withOpenssl = stdenv.hostPlatform.isLinux && builtins.elem "native-tls" buildFeatures;
-  emulator = stdenv.hostPlatform.emulator buildPackages;
-  exe = stdenv.hostPlatform.extensions.executable;
+  nativeTls = builtins.elem "native-tls" buildFeatures;
 
 in
-rustPlatform.buildRustPackage {
-  inherit
-    version
-    cargoHash
-    buildFeatures
-    buildNoDefaultFeatures
-    ;
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  inherit buildFeatures buildNoDefaultFeatures;
 
   pname = "himalaya";
+  version = "2.1.0";
+  cargoHash = "sha256-aBNgXnAjyNYe3FHQ5GhHek5OMWyc3+6h/CIg9qXejYU=";
 
   src = fetchFromGitHub {
-    inherit hash;
     owner = "pimalaya";
     repo = "himalaya";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-m+eJqHJ9tTHP6dqHyjDxe/fexoEX736Qs8KcrnCqku8=";
   };
 
+  # openssl should not be provided by vendors, not even on windows
   env.OPENSSL_NO_VENDOR = 1;
 
   nativeBuildInputs = [
@@ -47,19 +41,21 @@ rustPlatform.buildRustPackage {
     installShellFiles
   ];
 
-  buildInputs = lib.optional withOpenssl openssl;
+  buildInputs = lib.optional nativeTls openssl;
 
   postInstall =
-    lib.optionalString (lib.hasInfix "wine" emulator) ''
-      export WINEPREFIX="''${WINEPREFIX:-$(mktemp -d)}"
-      mkdir -p $WINEPREFIX
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/himalaya"
+        else
+          lib.getExe buildPackages.himalaya;
+    in
     ''
-    + ''
-      mkdir -p $out/share/{applications,completions,man,schemas}
-      cp assets/himalaya.desktop "$out"/share/applications/
-      ${emulator} "$out"/bin/himalaya${exe} completion -d "$out"/share/completions bash elvish fish powershell zsh
-      ${emulator} "$out"/bin/himalaya${exe} manual "$out"/share/man
-      ${emulator} "$out"/bin/himalaya${exe} json-schema "$out"/share/schemas
+      mkdir -p $out/share/{completions,man,schemas}
+      ${exe} completion -d "$out"/share/completions bash elvish fish powershell zsh
+      ${exe} manual "$out"/share/man
+      ${exe} json-schema "$out"/share/schemas
     ''
     + lib.optionalString installManPages ''
       installManPage "$out"/share/man/*
@@ -75,14 +71,16 @@ rustPlatform.buildRustPackage {
     description = "CLI to manage emails";
     mainProgram = "himalaya";
     homepage = "https://github.com/pimalaya/himalaya";
-    changelog = "https://github.com/pimalaya/himalaya/blob/v${version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
+    changelog = "https://github.com/pimalaya/himalaya/releases/tag/${finalAttrs.src.tag}";
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
     maintainers = with lib.maintainers; [
       soywod
       yanganto
     ];
   };
-}
+})
