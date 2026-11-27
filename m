From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gurk-rs: 0.10.2 -> 0.11.0
Date: Fri, 27 Nov 2026 15:18:39 +0000
Message-ID: <594222.patch.6af50fb38919@nixpkgs.nixlore.dev>
In-Reply-To: <594222@nixpkgs.nixlore.dev>
References: <594222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594222/commits/6af50fb38919e26232f5a3a22a44cb353eb4e59f
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gurk-rs/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gu/gurk-rs/package.nix b/pkgs/by-name/gu/gurk-rs/package.nix
index b744288ade5c..2f0fcd93802b 100644
--- a/pkgs/by-name/gu/gurk-rs/package.nix
+++ b/pkgs/by-name/gu/gurk-rs/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkgsBuildHost,
+  aws-lc,
   openssl,
   pkg-config,
   writableTmpDirAsHomeHook,
@@ -15,7 +16,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gurk-rs";
-  version = "0.10.2";
+  version = "0.11.0";
 
   __structuredAttrs = true;
 
@@ -23,14 +24,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "boxdot";
     repo = "gurk-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qJOmuwctXDm6kSQOfx4j6Vu/nfcJg7vX+zPr1RgtidE=";
+    hash = "sha256-RuDzSlFoNllCfi2GzGq/OmWhGGLL2w5yhCMe8BhZfII=";
   };
 
   postPatch = ''
     rm .cargo/config.toml
   '';
 
-  cargoHash = "sha256-HbqFWiRMx21OA5gLUjHDav01Kbd6lCD6ODd22hNZpDw=";
+  cargoHash = "sha256-DD8VS79jZ+YPQY1iVqDIbBh3/gtsuhA5Wj6H4CwegKQ=";
 
   nativeBuildInputs = [
     protobuf
@@ -38,6 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
     sqlite
     sqlcipher
