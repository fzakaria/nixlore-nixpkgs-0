From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iconic: 2025.9.1 -> 2026.8.1
Date: Mon, 07 Sep 2026 18:18:37 +0000
Message-ID: <560977.patch.f926bcc60545@nixpkgs.nixlore.dev>
In-Reply-To: <560977@nixpkgs.nixlore.dev>
References: <560977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560977/commits/f926bcc605458657a3cb5d1255ce3841dae423a0
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/iconic/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ic/iconic/package.nix b/pkgs/by-name/ic/iconic/package.nix
index 5193b6059e96..295189a41c24 100644
--- a/pkgs/by-name/ic/iconic/package.nix
+++ b/pkgs/by-name/ic/iconic/package.nix
@@ -19,27 +19,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iconic";
-  version = "2025.9.1";
+  version = "2026.8.1";
 
   src = fetchFromGitHub {
     owner = "youpie";
     repo = "Iconic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vjtPVE+n1p5DB+KewhylA9w1kVkpKyDz0WF5Mrd+BBM=";
+    hash = "sha256-Q6AB3SNqodjRiv9EqjfNHE9MTP+LpnuxG7oyjF4Uzd8=";
   };
 
   postPatch = ''
     substituteInPlace src/windows/file_handling.rs \
-      --replace-fail "/app" "$out"
-    substituteInPlace src/windows/regeneration.rs \
-      --replace-fail "/app" "$out"
-    substituteInPlace src/window.rs \
-      --replace-fail "create_dir" "create_dir_all"
+      --replace-fail '"/app/share/Iconic/folders/"' '"$out/share/Iconic/folders/"'
   '';
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-Ma+ryvDaFfP3BYrtuPPKMVjF2l83xP+T7GlIiOenRAo=";
+    hash = "sha256-l5UpqzgRcM5q7l14b5NAyLuY5QloAA20/0sYrEQA6QE=";
   };
 
   nativeBuildInputs = [
