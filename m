From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] sequoia-sqv: use OpenSSL crypto backend
Date: Sat, 05 Dec 2026 22:12:33 +0000
Message-ID: <598119.patch.9acf6c2eea5c@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/9acf6c2eea5c26975ff28c10c47cbe40cf1e2bd8
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-sqv/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sqv/package.nix b/pkgs/by-name/se/sequoia-sqv/package.nix
index cca44247b1c7..2954a8366637 100644
--- a/pkgs/by-name/se/sequoia-sqv/package.nix
+++ b/pkgs/by-name/se/sequoia-sqv/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitLab,
-  nettle,
+  openssl,
   nix-update-script,
   rustPlatform,
   pkg-config,
@@ -28,8 +28,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    nettle
+    openssl
   ];
+
+  # OpenSSL backend for PQC support
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ "crypto-openssl" ];
+
   # Install shell completion files and manual pages. Unfortunately it is hard to
   # predict the paths to all of these files generated during the build, and it
   # is impossible to control these using `$OUT_DIR` or alike, as implied by
