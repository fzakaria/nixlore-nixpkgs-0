From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluux-messenger: 0.18.3 -> 0.19.0
Date: Mon, 30 Nov 2026 23:30:37 +0000
Message-ID: <595848.patch.b08ecd8130e7@nixpkgs.nixlore.dev>
In-Reply-To: <595848@nixpkgs.nixlore.dev>
References: <595848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595848/commits/b08ecd8130e73dc8c8d757bd5b1ed4352e707497
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluux-messenger/package.nix | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/fl/fluux-messenger/package.nix b/pkgs/by-name/fl/fluux-messenger/package.nix
index bbb2d1e3fbd3..c30bd3029b6c 100644
--- a/pkgs/by-name/fl/fluux-messenger/package.nix
+++ b/pkgs/by-name/fl/fluux-messenger/package.nix
@@ -21,7 +21,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluux-messenger";
-  version = "0.18.3";
+  version = "0.19.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -29,25 +29,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "processone";
     repo = "fluux-messenger";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+CkcqoZ6COI0OFsuWtbOpSUeC76ct76UgK0umffyCG0=";
+    hash = "sha256-FcyOi22qcU+AKw4vxJdrViJyNGvP3hMzEu72VmQdJsU=";
   };
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
-    hash = "sha256-Vzc4EnJFtqh+fDLh4DHtXbt7syIViUHOLnTeIZKOIgs=";
+    hash = "sha256-fYbsrAj+LJuMtmRXwdIS4iVq8AaEYlsaOtjxAAmba+I=";
   };
 
   cargoRoot = "apps/fluux/src-tauri";
 
-  # The swift-rs pin is a macOS-only workaround that Cargo.lock lists as
-  # [[patch.unused]]; fetchCargoVendor does not vendor it, so the offline
-  # build would try to fetch it.
-  postPatch = ''
-    substituteInPlace ${finalAttrs.cargoRoot}/Cargo.toml \
-      --replace-fail 'swift-rs = { git = ' '# swift-rs = { git = '
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace ${finalAttrs.cargoRoot}/tauri.macos.conf.json \
       --replace-fail 'node scripts/tauri-macos-share.mjs' 'node apps/fluux/scripts/tauri-macos-share.mjs' \
       --replace-fail 'node scripts/tauri-macos-widgets.mjs' 'node apps/fluux/scripts/tauri-macos-widgets.mjs'
@@ -56,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "run('/usr/bin/xcrun', ['lipo'," "run('lipo', ["
   '';
 
-  cargoHash = "sha256-bkNAKJ6a0gMP+Ds02SqnNzG8RHAtzFnoxEcmoFsI6AY=";
+  cargoHash = "sha256-iO0hqemknilF2z0dlnYu4QDOfPzFN9t/9QmCeMyIzWQ=";
 
   nativeBuildInputs = [
     cargo-tauri.hook
