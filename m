From: "eveeifyeve" <kbkk7250@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xwin: 0.7.0 -> 0.9.0, add passthru.updateScript
Date: Thu, 06 Aug 2026 05:59:25 +0000
Message-ID: <549753.patch.3d18e85b771e@nixpkgs.nixlore.dev>
In-Reply-To: <549753@nixpkgs.nixlore.dev>
References: <549753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549753/commits/3d18e85b771e5b79eb809e024228985c1c877940
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwin/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/xw/xwin/package.nix b/pkgs/by-name/xw/xwin/package.nix
index 7c4a80f8674b..deacadc08342 100644
--- a/pkgs/by-name/xw/xwin/package.nix
+++ b/pkgs/by-name/xw/xwin/package.nix
@@ -5,19 +5,20 @@
   openssl,
   pkg-config,
   versionCheckHook,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xwin";
-  version = "0.7.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "Jake-Shadle";
     repo = "xwin";
     tag = finalAttrs.version;
-    hash = "sha256-p7rrZ2yxSpGKNuddcSO2wlvsIFj8LYG91tCK1mWO+NY=";
+    hash = "sha256-tccavt0VhA5l3rDXxbQu1ueQsoHV55g8/twKp11hrk8=";
   };
 
-  cargoHash = "sha256-e2uYAE2veYDNZpHr40bpIbplg7orW8oIxgZORhPpbFY=";
+  cargoHash = "sha256-jJBLrcMVGbP1NPDgdUPQYM8333XGo6ulbs4qBk2Np90=";
 
   strictDeps = true;
   nativeBuildInputs = [
@@ -28,11 +29,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
-  buildNoDefaultFeatures = true;
-  buildFeatures = [
-    "native-tls"
-  ];
-
   doCheck = true;
   # Requires network access
   checkFlags = [
@@ -46,6 +42,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   versionCheckProgram = placeholder "out" + "/bin/xwin";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Utility for downloading the Microsoft CRT & Windows SDK libraries";
     homepage = "https://github.com/Jake-Shadle/xwin";
