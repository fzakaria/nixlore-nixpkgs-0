From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-q-cli: use system libraries
Date: Tue, 10 Nov 2026 03:47:50 +0000
Message-ID: <585901.patch.0dce4863f2c1@nixpkgs.nixlore.dev>
In-Reply-To: <585901@nixpkgs.nixlore.dev>
References: <585901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585901/commits/0dce4863f2c15b537b9ca674ca1dd6c60325d961
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-q-cli/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/am/amazon-q-cli/package.nix b/pkgs/by-name/am/amazon-q-cli/package.nix
index 1b6ed5a99fed..2e334bb65fe1 100644
--- a/pkgs/by-name/am/amazon-q-cli/package.nix
+++ b/pkgs/by-name/am/amazon-q-cli/package.nix
@@ -1,5 +1,9 @@
 {
   lib,
+  oniguruma,
+  zstd,
+  pkg-config,
+  sqlite,
   fetchFromGitHub,
   rustPlatform,
   versionCheckHook,
@@ -20,9 +24,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    pkg-config
     rustPlatform.bindgenHook
   ];
 
+  buildInputs = [
+    sqlite
+    oniguruma
+    zstd
+  ];
+
   cargoHash = "sha256-BlHdEMt3Z/dBnU8PevH9/g/64G1Vz5lwAps0gv60cmw=";
 
   cargoBuildFlags = [
