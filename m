From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdcat: fix build by adding system libs
Date: Thu, 05 Nov 2026 04:06:33 +0000
Message-ID: <583453.patch.41dce2a29e3d@nixpkgs.nixlore.dev>
In-Reply-To: <583453@nixpkgs.nixlore.dev>
References: <583453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583453/commits/41dce2a29e3db72db26fa5a588ac2cd4346e7dc0
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/md/mdcat/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/md/mdcat/package.nix b/pkgs/by-name/md/mdcat/package.nix
index 89cfe2c583d5..8698ba565067 100644
--- a/pkgs/by-name/md/mdcat/package.nix
+++ b/pkgs/by-name/md/mdcat/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   curl,
+  oniguruma,
   stdenv,
   fetchFromGitHub,
   rustPlatform,
@@ -18,10 +19,12 @@ rustPlatform.buildRustPackage rec {
   pname = "mdcat";
   version = "2.19.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "BIRSAx2";
     repo = "mdcat";
-    rev = "mdcat-${version}";
+    tag = "mdcat-${version}";
     hash = "sha256-DJa6NPO8P5AjtVh7AuEZSPFN5pGuis3SIZI7rX00Eik=";
   };
 
@@ -33,6 +36,7 @@ rustPlatform.buildRustPackage rec {
   ];
   buildInputs = [
     curl
+    oniguruma
     openssl
   ];
 
