From: "Alejandro Quintanar" <alejandro@quihel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] term39: add darwin support
Date: Sun, 13 Sep 2026 15:17:46 +0000
Message-ID: <562914.patch.06ddc317960f@nixpkgs.nixlore.dev>
In-Reply-To: <562914@nixpkgs.nixlore.dev>
References: <562914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562914/commits/06ddc317960f0d9c8218fb869f8352dd24c84e8a
X-GitHub-Login: alejandroqh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/term39/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/term39/package.nix b/pkgs/by-name/te/term39/package.nix
index 26e9dac766f3..2b855db21428 100644
--- a/pkgs/by-name/te/term39/package.nix
+++ b/pkgs/by-name/te/term39/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
@@ -22,13 +23,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    # pam-sys (lockscreen) generates its bindings with bindgen; Linux only
     rustPlatform.bindgenHook
   ];
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     pam
   ];
 
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Reads the USER environment variable, which is unset in the sandbox
+    "--skip=lockscreen::auth::macos_auth::tests::test_get_username"
+    # Checks for /usr/bin/dscl, which is not visible in the sandbox
+    "--skip=lockscreen::auth::macos_auth::tests::test_macos_available"
+  ];
+
   meta = {
     description = "Modern, retro-styled terminal multiplexer with a classic MS-DOS aesthetic";
     homepage = "https://github.com/alejandroqh/term39";
@@ -36,6 +47,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ alejandroqh ];
     mainProgram = "term39";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
