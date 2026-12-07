From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resvg: split output
Date: Mon, 07 Dec 2026 09:01:24 +0000
Message-ID: <598660.patch.7cf1ccf0fb95@nixpkgs.nixlore.dev>
In-Reply-To: <598660@nixpkgs.nixlore.dev>
References: <598660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598660/commits/7cf1ccf0fb9548653171e7c6eab7b2e1c68aef0b
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resvg/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/resvg/package.nix b/pkgs/by-name/re/resvg/package.nix
index d49c59c5118a..a2d30e2702c8 100644
--- a/pkgs/by-name/re/resvg/package.nix
+++ b/pkgs/by-name/re/resvg/package.nix
@@ -22,6 +22,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-GWdP3R36YGZeu///XEHLuRMT6jqgH5ogWk4/tLzDJY4=";
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   cargoBuildFlags = [
     "--package=resvg"
     "--package=resvg-capi"
@@ -39,6 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --frozen \
       --release \
       --prefix=$out \
+      --includedir=$dev/include \
       --target=${stdenv.hostPlatform.rust.rustcTarget}
   '';
 
@@ -48,9 +54,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --frozen \
       --release \
       --prefix=$out \
+      --includedir=$dev/include \
       --target=${stdenv.hostPlatform.rust.rustcTarget}
 
-    install -Dm644 -t $out/include crates/c-api/*.h
+    moveToOutput "lib/libresvg.a" "$dev"
   '';
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
