From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] websocat: 1.14.0 -> 1.14.1, adopt
Date: Sun, 29 Mar 2026 21:00:52 +0000
Message-ID: <504808.patch.7218cc3acb3c@nixpkgs.nixlore.dev>
In-Reply-To: <504808@nixpkgs.nixlore.dev>
References: <504808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504808/commits/7218cc3acb3c3b68eeddbcb19438b38c4fb40707
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/vi/websocat/releases/tag/v1.14.1
diff: https://github.com/vi/websocat/compare/v1.14.0...v1.14.1
---
 pkgs/by-name/we/websocat/package.nix | 32 ++++++++++------------------
 1 file changed, 11 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/we/websocat/package.nix b/pkgs/by-name/we/websocat/package.nix
index c5bb24c18733..7846c7511507 100644
--- a/pkgs/by-name/we/websocat/package.nix
+++ b/pkgs/by-name/we/websocat/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   bash,
   fetchFromGitHub,
-  fetchpatch,
   libiconv,
   makeWrapper,
   openssl,
@@ -14,25 +13,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "websocat";
-  version = "1.14.0";
+  version = "1.14.1";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "vi";
     repo = "websocat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v5+9cbKe3c12/SrW7mgN6tvQIiAuweqvMIl46Ce9f2A=";
+    hash = "sha256-Ukz7qM6yT6LCdUxew8KhwTeEuz3JF7LOsoHKGM9rBmQ=";
   };
 
-  # Fix build with Rust 1.87
-  # FIXME: remove in next update
-  cargoPatches = [
-    (fetchpatch {
-      url = "https://github.com/vi/websocat/commit/d4455623e777231d69b029d69d7a17c0de2bafe7.diff";
-      hash = "sha256-OUQQ+3eESE3XcGgToErqvF8ItpT8YCMAZhbvRzkFKpc=";
-    })
-  ];
-
-  cargoHash = "sha256-3m7Gg//vjNjYlesEjKsdqjU48dAtgSeugxingr8OJyY=";
+  cargoHash = "sha256-taG+oi+9eh6CnhS7wKSxEzLXOtvVhtLT1D3EuS4AwWY=";
 
   nativeBuildInputs = [
     pkg-config
@@ -46,13 +38,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libiconv
   ];
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  buildFeatures = [ "ssl" ];
-
-  # Needed to get openssl-sys to use pkg-config.
-  env.OPENSSL_NO_VENDOR = 1;
-
   # The wrapping is required so that the "sh-c" option of websocat works even
   # if sh is not in the PATH (as can happen, for instance, when websocat is
   # started as a systemd service).
@@ -61,15 +46,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ bash ]}
   '';
 
+  # Darwin requires local networking for the checks
+  __darwinAllowLocalNetworking = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
   meta = {
     description = "Command-line client for WebSockets (like netcat/socat)";
     homepage = "https://github.com/vi/websocat";
-    changelog = "https://github.com/vi/websocat/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/vi/websocat/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       thoughtpolice
+      kybe236
     ];
     mainProgram = "websocat";
   };
