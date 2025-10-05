From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ruffle: use new version names; fix `meta.changelog` attribute
Date: Sun, 05 Oct 2025 18:55:21 +0000
Message-ID: <448931.patch.7957a734e919@nixpkgs.nixlore.dev>
In-Reply-To: <448931@nixpkgs.nixlore.dev>
References: <448931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448931/commits/7957a734e9199b6a6608819caeeb514797b04b14
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruffle/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index d1728d030498..2e678bb7e129 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -21,12 +21,12 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ruffle";
-  version = "0.2-nightly-2025-10-05";
+  version = "0.2.0-nightly-2025-10-05";
 
   src = fetchFromGitHub {
     owner = "ruffle-rs";
     repo = "ruffle";
-    tag = lib.strings.removePrefix "0.2-" finalAttrs.version;
+    tag = lib.strings.removePrefix "0.2.0-" finalAttrs.version;
     hash = "sha256-u12Qfc0fmcs7TU35/gqfRxjSpw9SDbc4+ebR7lGpvJI=";
   };
 
@@ -35,8 +35,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env =
     let
-      tag = lib.strings.removePrefix "0.2-" finalAttrs.version;
-      versionDate = lib.strings.removePrefix "0.2-nightly-" finalAttrs.version;
+      tag = lib.strings.removePrefix "0.2.0-" finalAttrs.version;
+      versionDate = lib.strings.removePrefix "0.2.0-nightly-" finalAttrs.version;
     in
     {
       VERGEN_IDEMPOTENT = "1";
@@ -116,7 +116,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           curl https://api.github.com/repos/ruffle-rs/ruffle/releases?per_page=1 | \
           jq -r ".[0].tag_name" \
         )"
-        exec nix-update --version "0.2-$version" ruffle
+        exec nix-update --version "0.2.0-$version" ruffle
       '';
     });
   };
@@ -135,11 +135,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
     homepage = "https://ruffle.rs/";
     downloadPage = "https://ruffle.rs/downloads";
-    changelog = "https://github.com/ruffle-rs/ruffle/releases/tag/${lib.strings.removePrefix "0.2" finalAttrs.version}";
     license = [
       lib.licenses.mit
       lib.licenses.asl20
     ];
+    changelog = "https://github.com/ruffle-rs/ruffle/releases/tag/${lib.strings.removePrefix "0.2.0-" finalAttrs.version}";
     maintainers = [
       lib.maintainers.jchw
       lib.maintainers.normalcea
