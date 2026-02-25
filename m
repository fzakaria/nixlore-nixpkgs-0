From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] b3sum: Add `versionCheckHook`
Date: Wed, 25 Feb 2026 23:32:00 +0000
Message-ID: <494186.patch.0b80569b400c@nixpkgs.nixlore.dev>
In-Reply-To: <494186@nixpkgs.nixlore.dev>
References: <494186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494186/commits/0b80569b400c52dcd05cfb20625c9129078355cf
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/b3/b3sum/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/b3/b3sum/package.nix b/pkgs/by-name/b3/b3sum/package.nix
index 8b079ab90923..0a486ae3b6c8 100644
--- a/pkgs/by-name/b3/b3sum/package.nix
+++ b/pkgs/by-name/b3/b3sum/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchCrate,
   rustPlatform,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -15,6 +16,11 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-w9l8dn4Ahck3NXuN4Ph9qmGoS767/mQRBgO9AT0CH3Y=";
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   meta = {
     description = "BLAKE3 cryptographic hash function";
     mainProgram = "b3sum";
