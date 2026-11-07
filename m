From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lk-jwt-service: add missing system dependencies
Date: Sat, 07 Nov 2026 15:37:13 +0000
Message-ID: <584539.patch.1e2890622311@nixpkgs.nixlore.dev>
In-Reply-To: <584539@nixpkgs.nixlore.dev>
References: <584539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584539/commits/1e2890622311f0dac0b4772cc80cc8a14de5cc76
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lk/lk-jwt-service/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/lk/lk-jwt-service/package.nix b/pkgs/by-name/lk/lk-jwt-service/package.nix
index c191801b1617..eac485c0b248 100644
--- a/pkgs/by-name/lk/lk-jwt-service/package.nix
+++ b/pkgs/by-name/lk/lk-jwt-service/package.nix
@@ -3,6 +3,8 @@
   rustPlatform,
   fetchFromGitHub,
   nixosTests,
+  pkg-config,
+  aws-lc,
   cacert,
 }:
 
@@ -21,6 +23,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-fWaeKuE9nr+yKT8ZInR79LDwwg1VsA2jdN/wdhtgln8=";
 
+  buildInputs = [
+    aws-lc
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
   # Tests spawn a local webserver
   __darwinAllowLocalNetworking = true;
 
