From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/51] sequoia-sop: use OpenSSL crypto backend
Date: Mon, 07 Dec 2026 22:57:58 +0000
Message-ID: <598990.patch.27978dd30d9f@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/27978dd30d9f9e94363bc9026dac1d0e65ad2b23
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-sop/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sop/package.nix b/pkgs/by-name/se/sequoia-sop/package.nix
index bdb7e6792d9e..f7cbbfe7309e 100644
--- a/pkgs/by-name/se/sequoia-sop/package.nix
+++ b/pkgs/by-name/se/sequoia-sop/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitLab,
-  nettle,
+  openssl,
   nix-update-script,
   installShellFiles,
   rustPlatform,
@@ -32,11 +32,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    nettle
+    openssl
     sqlite
   ];
 
-  buildFeatures = [ "cli" ];
+  # OpenSSL backend for PQC support
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "cli"
+    "crypto-openssl"
+  ];
 
   env.ASSET_OUT_DIR = "target";
 
@@ -56,10 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "version";
 
   passthru.updateScript = nix-update-script {
-    # Skip "post quantum releases", see:
-    # - https://github.com/NixOS/nixpkgs/pull/589823
-    # - https://gitlab.com/sequoia-pgp/sequoia-sq/-/work_items/605
-    # - https://sequoia-pgp.org/blog/2025/11/15/202511-post-quantum-cryptography/
+    # skip -pqc pre-release tags
     extraArgs = [
       "--version-regex"
       "^v([0-9.]+)$"
