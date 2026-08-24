From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-xet: enable __structuredAttrs, use gitMinimal in tests
Date: Mon, 24 Aug 2026 00:34:22 +0000
Message-ID: <555907.patch.5b1fe66d2626@nixpkgs.nixlore.dev>
In-Reply-To: <555907@nixpkgs.nixlore.dev>
References: <555907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555907/commits/5b1fe66d262625ee0249ec75520d16a223de6da6
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gi/git-xet/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-xet/package.nix b/pkgs/by-name/gi/git-xet/package.nix
index 4ee5bd74e8ff..d5f49491415a 100644
--- a/pkgs/by-name/gi/git-xet/package.nix
+++ b/pkgs/by-name/gi/git-xet/package.nix
@@ -7,13 +7,15 @@
   pkg-config,
   openssl,
   zlib,
-  git,
+  gitMinimal,
   git-lfs,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-xet";
   version = "0.2.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "xet-core";
@@ -36,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildAndTestSubdir = "git_xet";
 
   nativeCheckInputs = [
-    git
+    gitMinimal
     git-lfs
   ];
   nativeInstallCheckInputs = [
