From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluux-messenger: 0.18.1 -> 0.18.2
Date: Fri, 06 Nov 2026 06:30:59 +0000
Message-ID: <583883.patch.f5823e3ab4c3@nixpkgs.nixlore.dev>
In-Reply-To: <583883@nixpkgs.nixlore.dev>
References: <583883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583883/commits/f5823e3ab4c331613e13444a4a6bae033d40ad5d
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluux-messenger/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fl/fluux-messenger/package.nix b/pkgs/by-name/fl/fluux-messenger/package.nix
index a6eff1c14cf6..2837668caed0 100644
--- a/pkgs/by-name/fl/fluux-messenger/package.nix
+++ b/pkgs/by-name/fl/fluux-messenger/package.nix
@@ -8,6 +8,7 @@
   npmHooks,
   fetchNpmDeps,
   pkg-config,
+  aws-lc,
   webkitgtk_4_1,
   libayatana-appindicator,
   libxscrnsaver,
@@ -20,7 +21,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluux-messenger";
-  version = "0.18.1";
+  version = "0.18.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -28,13 +29,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "processone";
     repo = "fluux-messenger";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3hOe7pEs9QMuAX4K3SGrDRFIjpWK4PEsR3KuQVbGr9Y=";
+    hash = "sha256-AFtf5GIrecR/MKDMq6Mh858TJXow9pNDgqnlQriI1T8=";
   };
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
-    hash = "sha256-mKGzLzgMtdY09x/pHBd1R1HZbUccofl1Ho0xE1hYuMw=";
+    hash = "sha256-OFJqWMLYPQfkp3pcENkJCwVEM8cv1uZgODOuNB3eFdc=";
   };
 
   cargoRoot = "apps/fluux/src-tauri";
@@ -54,7 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "run('/usr/bin/xcrun', ['lipo'," "run('lipo', ["
   '';
 
-  cargoHash = "sha256-BEhToIykuf4ZMHlYETzZ3hdaVcjbp25FLSflLawcj6s=";
+  cargoHash = "sha256-7xLyxDMHfU3yBENE+lDTS9TMu3YeXE6B/+TKBYqGeLA=";
 
   nativeBuildInputs = [
     cargo-tauri.hook
@@ -68,7 +69,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     autoPatchelfHook
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
+    aws-lc
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     webkitgtk_4_1
     libayatana-appindicator
     libxscrnsaver
