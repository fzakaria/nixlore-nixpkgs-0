From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fixup! cargo-maintained: init at 0.3.0
Date: Sat, 24 Jan 2026 10:08:58 +0000
Message-ID: <483312.patch.de57b71aa7c5@nixpkgs.nixlore.dev>
In-Reply-To: <483312@nixpkgs.nixlore.dev>
References: <483312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483312/commits/de57b71aa7c533020347bbc4bbc80d36163dcd94
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-maintained/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-maintained/package.nix b/pkgs/by-name/ca/cargo-maintained/package.nix
index 4dd6ccd5e17f..6dac2beb583e 100644
--- a/pkgs/by-name/ca/cargo-maintained/package.nix
+++ b/pkgs/by-name/ca/cargo-maintained/package.nix
@@ -1,8 +1,9 @@
 {
   lib,
-  stdenv,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  openssl,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -16,6 +17,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     sha256 = "sha256-YKwQjeJf4vZQO6r8ngG0faxVAmxmlKmMhsA9nbdtsbg=";
   };
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
   cargoHash = "sha256-BJ0Mky86kf+KDiPh2HuLsaY/ixxUL96P0mcywC7/iCc=";
 
   meta = {
