From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfs-cli: 0.1.36 -> 0.1.37, use system aws-lc
Date: Sat, 07 Nov 2026 18:04:31 +0000
Message-ID: <584611.patch.6e82e190e48a@nixpkgs.nixlore.dev>
In-Reply-To: <584611@nixpkgs.nixlore.dev>
References: <584611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584611/commits/6e82e190e48a725947ac497a55ab9144e6a840f3
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustfs-cli/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustfs-cli/package.nix b/pkgs/by-name/ru/rustfs-cli/package.nix
index 55763b0368e1..0b4c6248e335 100644
--- a/pkgs/by-name/ru/rustfs-cli/package.nix
+++ b/pkgs/by-name/ru/rustfs-cli/package.nix
@@ -2,25 +2,32 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  aws-lc,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustfs-cli";
-  version = "0.1.36";
+  version = "0.1.37";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustfs";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KKidgJMijvcxp5Ek0gknEdr5paHyarXYAB75e7feKEQ=";
+    hash = "sha256-5qBjTNnfVv4fsFXFkvkJyuZ0lmE9ZE7bEmuAmcg1388=";
   };
 
-  cargoHash = "sha256-CmPMjJc/yyn0csYsKJawzfc+Rkz2gYWCmJVkgJLz/pQ=";
+  cargoHash = "sha256-+iaR7BwlWeyiz9L2b2vsQelMTPaux4LDbXDuLGAR4Ng=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
 
   passthru.updateScript = nix-update-script { };
 
+  __darwinAllowLocalNetworking = true;
   meta = {
     description = "A S3-compatible command-line client written in Rust";
     homepage = "https://github.com/rustfs/cli";
