From: "Dallin Hogenson" <dallin.hogenson@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obscura: add render support
Date: Tue, 25 Aug 2026 16:33:53 +0000
Message-ID: <556450.patch.dd77ae6efbe5@nixpkgs.nixlore.dev>
In-Reply-To: <556450@nixpkgs.nixlore.dev>
References: <556450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556450/commits/dd77ae6efbe584ca0946ea4cdbe855a89722c074
X-GitHub-Login: dhogenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obscura/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/ob/obscura/package.nix b/pkgs/by-name/ob/obscura/package.nix
index 05039b81a67a..483a3b176db4 100644
--- a/pkgs/by-name/ob/obscura/package.nix
+++ b/pkgs/by-name/ob/obscura/package.nix
@@ -5,6 +5,9 @@
   rustPlatform,
   openssl,
   pkg-config,
+  cmake,
+  perl,
+  git,
   nix-update-script,
   versionCheckHook,
   _experimental-update-script-combinators,
@@ -27,8 +30,24 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-tBuPQjjqXkF+vcBRXXyi9+gcBzg8L3QH2jjixBzGODE=";
 
+  # Enable the `render` (HTML rendering/PDF) and `stealth` (anti-bot
+  # evasion) features.
+  buildFeatures = [
+    "render"
+    "stealth"
+  ];
+
   nativeBuildInputs = [
     pkg-config
+    # Sets LIBCLANG_PATH/BINDGEN_EXTRA_CLANG_ARGS for crates using the
+    # `bindgen` crate at build time (e.g. boringssl's rust bindings).
+    rustPlatform.bindgenHook
+    # btls-sys (pulled in via the `render` feature) builds its bundled
+    # BoringSSL checkout with CMake during the build.
+    cmake
+    perl
+    # btls-sys also runs `git init` on the BoringSSL checkout.
+    git
   ];
 
   buildInputs = [
