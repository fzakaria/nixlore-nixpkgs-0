From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] semtools: fix build with sys libs, modernize
Date: Sun, 08 Nov 2026 21:26:09 +0000
Message-ID: <585126.patch.9b71495e0423@nixpkgs.nixlore.dev>
In-Reply-To: <585126@nixpkgs.nixlore.dev>
References: <585126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585126/commits/9b71495e04236c4612456542ccae7abae3eed796
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/se/semtools/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/semtools/package.nix b/pkgs/by-name/se/semtools/package.nix
index 76b28a1696a0..81f03d46357c 100644
--- a/pkgs/by-name/se/semtools/package.nix
+++ b/pkgs/by-name/se/semtools/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   nix-update-script,
   openssl,
+  oniguruma,
+  zstd,
   pkg-config,
   protobuf,
 }:
@@ -12,6 +14,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "semtools";
   version = "3.0.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "run-llama";
     repo = "semtools";
@@ -26,7 +30,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     protobuf
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    oniguruma
+    zstd
+  ];
 
   checkFlags = [
     # Require network
@@ -39,7 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Semantic search and document parsing tools for the command line";
     homepage = "https://github.com/run-llama/semtools";
-    changelog = "https://github.com/run-llama/semtools/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/run-llama/semtools/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.amadejkastelic ];
   };
