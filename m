From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iconic: 2025.3.2 -> 2025.9.1
Date: Wed, 12 Nov 2025 19:00:58 +0000
Message-ID: <461012.patch.cb7455c2ab5c@nixpkgs.nixlore.dev>
In-Reply-To: <461012@nixpkgs.nixlore.dev>
References: <461012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461012/commits/cb7455c2ab5cef28213fe5fb11dd54b0f3463603
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/iconic/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ic/iconic/package.nix b/pkgs/by-name/ic/iconic/package.nix
index 293de5d6c18e..9bf12f4a5bf8 100644
--- a/pkgs/by-name/ic/iconic/package.nix
+++ b/pkgs/by-name/ic/iconic/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iconic";
-  version = "2025.3.2";
+  version = "2025.9.1";
 
   src = fetchFromGitHub {
     owner = "youpie";
     repo = "Iconic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mj95GShV/PxFXweL14zTVANO10CGpXyktJjJGtD1XS8=";
+    hash = "sha256-vjtPVE+n1p5DB+KewhylA9w1kVkpKyDz0WF5Mrd+BBM=";
   };
 
   postPatch = ''
@@ -33,15 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "/app" "$out"
     substituteInPlace src/windows/regeneration.rs \
       --replace-fail "/app" "$out"
-    substituteInPlace src/config.rs \
-      --replace-fail "/app" "$out"
     substituteInPlace src/window.rs \
       --replace-fail "create_dir" "create_dir_all"
   '';
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-/D4l85PO2h+172f8AgQFze665otIeouxEdVL56f+hoM=";
+    hash = "sha256-Ma+ryvDaFfP3BYrtuPPKMVjF2l83xP+T7GlIiOenRAo=";
   };
 
   nativeBuildInputs = [
