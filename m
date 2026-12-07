From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/51] sequoia-chameleon-gnupg: 0.13.1 -> 0.13.2, use OpenSSL crypto backend
Date: Mon, 07 Dec 2026 22:58:02 +0000
Message-ID: <598990.patch.e2d298d482e3@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/e2d298d482e3a44ecfccea75a6d03ceca13e03d5
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../se/sequoia-chameleon-gnupg/package.nix    | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
index 415feafc741f..39838cb2dd8f 100644
--- a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
+++ b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
@@ -2,9 +2,10 @@
   lib,
   rustPlatform,
   fetchFromGitLab,
+  aws-lc,
+  capnproto,
   pkg-config,
   makeWrapper,
-  nettle,
   openssl,
   sqlite,
   gnupg,
@@ -15,30 +16,38 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sequoia-chameleon-gnupg";
-  version = "0.13.1";
+  version = "0.13.2";
 
   src = fetchFromGitLab {
     owner = "sequoia-pgp";
     repo = "sequoia-chameleon-gnupg";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-K9aeWrqJGPx2RymCXWNdNUTXXtO4NNm6Rd3jz+YxEi0=";
+    hash = "sha256-+NZ6IVYcF+g65r883l5waTsuK1KeHJo4P66P3TTQ06s=";
   };
 
-  cargoHash = "sha256-d+Ew05pYpUepqsYLTcI3j2qcplXn2hDACyzXXDx6hNg=";
+  cargoHash = "sha256-yoZExW2gulDFB6oc5rFizeYXXcVwrQbGlAgE2FdJlUA=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
+    capnproto
     pkg-config
     makeWrapper
     installShellFiles
   ];
 
   buildInputs = [
-    nettle
+    aws-lc
     openssl
     sqlite
   ];
 
+  # OpenSSL backend for PQC support
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "crypto-openssl"
+    "dane"
+  ];
+
   env.ASSET_OUT_DIR = "target";
 
   postInstall = ''
