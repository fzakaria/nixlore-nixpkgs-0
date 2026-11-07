From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcat-unwrapped: fix build with sys libs
Date: Sat, 07 Nov 2026 22:11:02 +0000
Message-ID: <584716.patch.2a289a23c4d7@nixpkgs.nixlore.dev>
In-Reply-To: <584716@nixpkgs.nixlore.dev>
References: <584716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584716/commits/2a289a23c4d7da5305b6a7501892c81e2bbc8d7b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/mc/mcat-unwrapped/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/mc/mcat-unwrapped/package.nix b/pkgs/by-name/mc/mcat-unwrapped/package.nix
index e90fba85aa32..0c2fb8614913 100644
--- a/pkgs/by-name/mc/mcat-unwrapped/package.nix
+++ b/pkgs/by-name/mc/mcat-unwrapped/package.nix
@@ -4,8 +4,11 @@
   fetchFromGitHub,
   installShellFiles,
   stdenv,
+  aws-lc,
   buildPackages,
   nix-update-script,
+  oniguruma,
+  pkg-config,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mcat-unwrapped";
@@ -22,6 +25,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    oniguruma
   ];
 
   checkFlags = [
