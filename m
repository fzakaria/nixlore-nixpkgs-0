From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] sydbox: build pandora
Date: Tue, 24 Nov 2026 15:00:53 +0000
Message-ID: <592611.patch.24422af56c23@nixpkgs.nixlore.dev>
In-Reply-To: <592611@nixpkgs.nixlore.dev>
References: <592611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592611/commits/24422af56c234c24f15ec8f41dd5bc07de197345
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sydbox/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index ca077b22b6f4..6b0fe0f9313b 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -39,6 +39,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
+  cargoBuildFlags = [
+    "--package=syd"
+    "--package=pandora_box"
+  ];
+
+  # pandora's integration tests expect test binaries directly in target/
+  postPatch = ''
+    substituteInPlace pandora/Cargo.toml \
+      --replace-fail 'name = "tests"' $'name = "tests"\ntest = false'
+  '';
+
   checkFlags = [
     "--exact"
 
@@ -81,7 +92,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=dl::tests::test_has_vdso_symbol_1"
   ];
 
-  cargoTestFlags = [
+  cargoTestFlags = finalAttrs.cargoBuildFlags ++ [
     "--no-fail-fast"
   ];
 
