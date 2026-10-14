From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] garage: use system-libs instead of bundled-libs
Date: Wed, 14 Oct 2026 17:09:46 +0000
Message-ID: <574068.patch.7743c7dd3b17@nixpkgs.nixlore.dev>
In-Reply-To: <574068@nixpkgs.nixlore.dev>
References: <574068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574068/commits/7743c7dd3b17cc63721ac74bef6101915c6b2a53
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Tom Herbers <mail@tomherbers.de>
Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 6e85f28cd81b22c7de89eb41b98b04c162fad96d)
---
 pkgs/tools/filesystems/garage/default.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index 9440190740ca..5668b43e8357 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -4,9 +4,12 @@
   fetchFromGitea,
   fetchpatch2,
   installShellFiles,
+  libsodium,
   openssl,
   pkg-config,
   protobuf,
+  sqlite,
+  zstd,
   cacert,
   nix-update-script,
   nixosTests,
@@ -30,7 +33,7 @@ let
         domain = "git.deuxfleurs.fr";
         owner = "Deuxfleurs";
         repo = "garage";
-        rev = "v${version}";
+        tag = "v${version}";
         inherit hash;
       };
 
@@ -43,19 +46,28 @@ let
       ];
 
       buildInputs = [
+        libsodium
         openssl
+        sqlite
+        zstd
       ];
 
       checkInputs = [
         cacert
       ];
 
-      env.OPENSSL_NO_VENDOR = true;
+      env = {
+        OPENSSL_NO_VENDOR = true;
+        SODIUM_USE_PKG_CONFIG = true;
+        LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+        ZSTD_SYS_USE_PKG_CONFIG = true;
+      };
 
-      # See https://git.deuxfleurs.fr/Deuxfleurs/garage/src/tag/v2.3.0/nix/compile.nix#L71-L78
+      # See https://git.deuxfleurs.fr/Deuxfleurs/garage/src/tag/v2.4.1/nix/compile.nix#L71-L78
       # on version changes for checking if changes are required here
+      buildNoDefaultFeatures = true;
       buildFeatures = [
-        "bundled-libs"
+        "system-libs"
         "consul-discovery"
         "fjall"
         "journald"
