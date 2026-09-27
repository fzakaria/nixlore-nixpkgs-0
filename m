From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-bundle: add philocalyst to maintainers
Date: Sun, 27 Sep 2026 17:03:09 +0000
Message-ID: <567563.patch.ea2e2b146a72@nixpkgs.nixlore.dev>
In-Reply-To: <567563@nixpkgs.nixlore.dev>
References: <567563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567563/commits/ea2e2b146a72a1a03318c215bdf7bb40f90044bf
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-bundle/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-bundle/package.nix b/pkgs/by-name/ca/cargo-bundle/package.nix
index 3f956cdb719e..b911cf4ae6ff 100644
--- a/pkgs/by-name/ca/cargo-bundle/package.nix
+++ b/pkgs/by-name/ca/cargo-bundle/package.nix
@@ -16,6 +16,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.12.0";
 
   __structuredAttrs = true;
+  strictDeps = true;
 
   # git source doesn't ship a cargo.lock
   src = fetchCrate {
@@ -29,8 +30,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # assuming a cargo debug-build layout (target/debug/cargo-bundle)
   patches = [ ./tests-env.patch ];
 
-  # native-tls links openssl on Linux, found via pkg-config; on darwin it
-  # uses the Security/system-libs framework instead
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     pkg-config
   ];
@@ -52,10 +51,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Wrap rust executables in OS-specific app bundles";
     longDescription = ''
-      cargo-bundle is a tool used to generate installers or app bundles for
-      executables built with cargo. It can create .app and .dmg bundles for
-      macOS, .deb packages and AppImage bundles for Linux, and .msi
-      installers for Windows (iOS and Windows support is experimental).
+      cargo-bundle is a tool used to generate installers
+      or app bundles for executables built with cargo.
+      It can create .app and .dmg bundles for macOS, .deb packages and AppImage bundles for Linux,
+      and .msi installers for Windows (iOS and Windows support is experimental).
     '';
     homepage = "https://github.com/burtonageo/cargo-bundle";
     changelog = "https://github.com/burtonageo/cargo-bundle/tags";
@@ -63,7 +62,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
       mit
     ];
-    maintainers = [ lib.maintainers.progrm_jarvis ];
+    maintainers = [
+      lib.maintainers.progrm_jarvis
+      lib.maintainers.philocalyst
+    ];
     mainProgram = "cargo-bundle";
     platforms = lib.platforms.unix;
   };
