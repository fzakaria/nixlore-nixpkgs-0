From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leetcode-cli: cleanup
Date: Tue, 24 Feb 2026 03:35:44 +0000
Message-ID: <493548.patch.d244ad11574b@nixpkgs.nixlore.dev>
In-Reply-To: <493548@nixpkgs.nixlore.dev>
References: <493548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493548/commits/d244ad11574bf43f80165bd51ad740574adf2cb5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leetcode-cli/package.nix | 31 ++++++++++++------------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/le/leetcode-cli/package.nix b/pkgs/by-name/le/leetcode-cli/package.nix
index 430a1412dc38..0e111b922c04 100644
--- a/pkgs/by-name/le/leetcode-cli/package.nix
+++ b/pkgs/by-name/le/leetcode-cli/package.nix
@@ -1,36 +1,36 @@
 {
-  lib,
+  dbus,
   fetchCrate,
-  rustPlatform,
-  pkg-config,
   installShellFiles,
+  lib,
+  nix-update-script,
   openssl,
-  dbus,
+  pkg-config,
+  rustPlatform,
   sqlite,
   stdenv,
-  testers,
-  leetcode-cli,
+  versionCheckHook,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "leetcode-cli";
   version = "0.5.0";
 
   src = fetchCrate {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-EafEz5MhY9f56N1LCPaW+ktYrV01r9vHCbublDnfAKg=";
   };
 
   cargoHash = "sha256-8bHpNckEsJ4VWlmEaDTeMW+Txi9SQh30lK5CKKperC8=";
 
   nativeBuildInputs = [
-    pkg-config
     installShellFiles
+    pkg-config
   ];
 
   buildInputs = [
-    openssl
     dbus
+    openssl
     sqlite
   ];
 
@@ -41,11 +41,10 @@ rustPlatform.buildRustPackage rec {
       --zsh <($out/bin/leetcode completions zsh)
   '';
 
-  passthru.tests = testers.testVersion {
-    package = leetcode-cli;
-    command = "leetcode -V";
-    version = "leetcode ${version}";
-  };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Leetcode CLI utility";
@@ -54,4 +53,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ congee ];
     mainProgram = "leetcode";
   };
-}
+})
