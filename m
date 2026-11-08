From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warpgate: fix system libraries
Date: Sun, 08 Nov 2026 17:46:14 +0000
Message-ID: <585023.patch.ac901eb2304a@nixpkgs.nixlore.dev>
In-Reply-To: <585023@nixpkgs.nixlore.dev>
References: <585023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585023/commits/ac901eb2304a91ffb8db1ec9d55703b31be4fd91
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warpgate/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/warpgate/package.nix b/pkgs/by-name/wa/warpgate/package.nix
index 6b9e85b68a10..90364802f324 100644
--- a/pkgs/by-name/wa/warpgate/package.nix
+++ b/pkgs/by-name/wa/warpgate/package.nix
@@ -3,11 +3,16 @@
   replaceVars,
   fetchFromGitHub,
   rustPlatform,
+  aws-lc,
   buildNpmPackage,
   openapi-generator-cli,
   nixosTests,
   nix-update-script,
+  openssl,
   perl,
+  pkg-config,
+  sqlite,
+  zstd,
   withRDPLegacyTLSBackend ? false,
 }:
 rustPlatform.buildRustPackage (
@@ -60,7 +65,17 @@ rustPlatform.buildRustPackage (
       RUSTFLAGS = "--cfg tokio_unstable";
     };
 
-    nativeBuildInputs = lib.optional withRDPLegacyTLSBackend perl;
+    nativeBuildInputs = [
+      pkg-config
+    ]
+    ++ lib.optional withRDPLegacyTLSBackend perl;
+
+    buildInputs = [
+      aws-lc
+      sqlite
+      zstd
+    ]
+    ++ lib.optional withRDPLegacyTLSBackend openssl;
 
     buildFeatures = [
       "postgres"
