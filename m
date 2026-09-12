From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] rauthy: update to master with password reset fix
Date: Sat, 12 Sep 2026 12:36:42 +0000
Message-ID: <562580.patch.6c4e51c851b3@nixpkgs.nixlore.dev>
In-Reply-To: <562580@nixpkgs.nixlore.dev>
References: <562580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562580/commits/6c4e51c851b396ec1702a08b28a08f4bf4f9ab82
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rauthy/package.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
index 9c5b0bdea94d..3da6f67e02ce 100644
--- a/pkgs/by-name/ra/rauthy/package.nix
+++ b/pkgs/by-name/ra/rauthy/package.nix
@@ -43,16 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-VdOJOine6UQ/muVANoOiw5F3ECQ1OXPXqCuCoA3sLEA=";
   };
 
-  cargoHash = "sha256-MqLGaP+4H7UP6vuoexAnTrkxo8345lckWI6wwluwZN4=";
-
-  postPatch = ''
-        substituteInPlace src/api_types/src/users.rs \
-          --replace-fail \
-            '#[cfg_attr(debug_assertions, derive(Serialize))]
-    #[serde(rename_all = "lowercase")]' \
-            '#[derive(Serialize)]
-    #[serde(rename_all = "lowercase")]'
-  '';
+  cargoHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
 
   preBuild = ''
     pushd src/wasm-modules
