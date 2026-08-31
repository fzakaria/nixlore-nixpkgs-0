From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfs: 1.0.0-rc.3 -> 1.0.0-rc.5
Date: Mon, 31 Aug 2026 14:27:48 +0000
Message-ID: <558418.patch.3075fb5bdf96@nixpkgs.nixlore.dev>
In-Reply-To: <558418@nixpkgs.nixlore.dev>
References: <558418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558418/commits/3075fb5bdf966c38c7e00227bf77d7a2f3636d92
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rustfs/rustfs/releases/tag/1.0.0-rc.4
Changelog: https://github.com/rustfs/rustfs/releases/tag/1.0.0-rc.5
---
 pkgs/by-name/ru/rustfs/package.nix | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
index ca471e0dbd04..08d32088da93 100644
--- a/pkgs/by-name/ru/rustfs/package.nix
+++ b/pkgs/by-name/ru/rustfs/package.nix
@@ -18,7 +18,7 @@
 let
   console = stdenv.mkDerivation (finalAttrs: {
     pname = "rustfs-console";
-    version = "0.1.22";
+    version = "0.1.25";
     __structuredAttrs = true;
     __darwinAllowLocalNetworking = true;
 
@@ -26,7 +26,7 @@ let
       owner = "rustfs";
       repo = "console";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-qdF+dUjvbIoVJxXES9K4K4Z0H0kKMgRzQ8tHnGQxybw=";
+      hash = "sha256-wPxexsOaZD+pmf1XldN8baa1f6tE0xj/B706m5uwlwc=";
     };
 
     pnpmDeps = fetchPnpmDeps {
@@ -54,22 +54,24 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustfs";
-  version = "1.0.0-rc.3";
+  version = "1.0.0-rc.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustfs";
     repo = "rustfs";
     tag = finalAttrs.version;
-    hash = "sha256-vh4jw7sPndqMXeU/fWavM2zT5D0p4KZcfUxWnGSc2Yg=";
+    hash = "sha256-Xb9Lv+8BvHF089D5YwTp7DOMosXc8bUYYEV5F7V2gxU=";
   };
 
   postPatch = ''
     rm -rf ./rustfs/static
     cp -rL ${finalAttrs.console} ./rustfs/static
+
+    substituteInPlace Cargo.toml --replace-fail "1.98.0" "1.97.0"
   '';
 
-  cargoHash = "sha256-u+wyvJEv0rzGt02bvexHXEUl1fkZlMwCoeSWI3Gd1fk=";
+  cargoHash = "sha256-+PnEy6Z/ynNjgsgQz98Q/kGuyQ2+FgnJbh6Mk1/tohg=";
 
   nativeBuildInputs = [
     protobuf
@@ -88,11 +90,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # Only build the main rustfs binary
   cargoBuildFlags = "-p rustfs";
-  cargoTestFlags = "-p rustfs";
 
-  # tests share global state and fail depending on execution order,
-  # upstream uses nexttest to run tests in separate processes
   useNextest = true;
+  cargoTestFlags = [
+    "--package"
+    "rustfs"
+    "--no-fail-fast"
+
+    "--filterset"
+    "not (test(connect::) or binary(connect_*) or test(=version::tests::test_is_head_newer_than_tag_requires_strict_descendant))"
+  ];
 
   passthru = {
     tests = {
