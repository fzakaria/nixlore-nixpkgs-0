From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] rauthy: update to upstream main after password reset fix
Date: Sat, 12 Sep 2026 12:36:43 +0000
Message-ID: <562580.patch.edaa0003d75f@nixpkgs.nixlore.dev>
In-Reply-To: <562580@nixpkgs.nixlore.dev>
References: <562580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562580/commits/edaa0003d75fe1c447eb727c4228a6a93ebbcaf6
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rauthy/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
index 3da6f67e02ce..7da425e6e224 100644
--- a/pkgs/by-name/ra/rauthy/package.nix
+++ b/pkgs/by-name/ra/rauthy/package.nix
@@ -15,13 +15,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rauthy";
-  version = "0-unstable-2026-09-11";
+  version = "0-unstable-2026-09-14";
 
   src = fetchFromGitHub {
     owner = "sebadob";
     repo = "rauthy";
-    rev = "53125a91665a8eb4038ece01bee1d121b5590f4c";
-    hash = "sha256-NFtdz8T7CKt3Hq+TmoH2Lv4LHsbguZFyzZufoRWGZwQ=";
+    rev = "5c3e2bb4f1735fd684d804eff03c98c9ef23f16e";
+    hash = "sha256-RKO4KHuzKq1k+jRL6Pl5RWMVkYx7QCstTSL7YIfnsC8=";
   };
 
   nativeBuildInputs = [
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
