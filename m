From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ripasso-cursive: enable structuredAttrs
Date: Sat, 17 Oct 2026 15:07:27 +0000
Message-ID: <575297.patch.b82a8c1a47dc@nixpkgs.nixlore.dev>
In-Reply-To: <575297@nixpkgs.nixlore.dev>
References: <575297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575297/commits/b82a8c1a47dcf6ad6197e59a82a3790364d14fb9
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripasso-cursive/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/ripasso-cursive/package.nix b/pkgs/by-name/ri/ripasso-cursive/package.nix
index fb5e4b50300b..6a6f84a6935d 100644
--- a/pkgs/by-name/ri/ripasso-cursive/package.nix
+++ b/pkgs/by-name/ri/ripasso-cursive/package.nix
@@ -24,6 +24,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.7.0";
   pname = "ripasso-cursive";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "cortex";
     repo = "ripasso";
@@ -37,7 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./fix-tests.patch
   ];
 
-  cargoBuildFlags = [ "-p ripasso-cursive" ];
+  cargoBuildFlags = [ "--package=ripasso-cursive" ];
 
   nativeBuildInputs = [
     gpgme
