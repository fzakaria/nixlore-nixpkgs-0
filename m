From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] rauthy: update master package and build fix
Date: Sat, 12 Sep 2026 12:36:40 +0000
Message-ID: <562580.patch.fc05f654a690@nixpkgs.nixlore.dev>
In-Reply-To: <562580@nixpkgs.nixlore.dev>
References: <562580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562580/commits/fc05f654a69009ef6bade5c9b30593c724cb9563
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rauthy/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
index 3da6f67e02ce..a3eaf60946be 100644
--- a/pkgs/by-name/ra/rauthy/package.nix
+++ b/pkgs/by-name/ra/rauthy/package.nix
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wasm-pack
   ];
 
-  buildInputs = [ rust-jemalloc-sys-unprefixed ];
+  buildInputs = [rust-jemalloc-sys-unprefixed];
 
   npmRoot = "frontend";
 
@@ -43,7 +43,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-VdOJOine6UQ/muVANoOiw5F3ECQ1OXPXqCuCoA3sLEA=";
   };
 
-  cargoHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  cargoHash = "sha256-MqLGaP+4H7UP6vuoexAnTrkxo8345lckWI6wwluwZN4=";
+
+  postPatch = ''
+        substituteInPlace src/api_types/src/users.rs \
+          --replace-fail \
+            '#[cfg_attr(debug_assertions, derive(Serialize))]
+    #[serde(rename_all = "lowercase")]' \
+            '#[derive(Serialize)]
+    #[serde(rename_all = "lowercase")]'
+  '';
 
   preBuild = ''
     pushd src/wasm-modules
@@ -59,7 +68,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doCheck = false;
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {};
   };
 
   meta = {
