From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripasso-cursive: enable structuredAttrs
Date: Mon, 02 Nov 2026 23:35:06 +0000
Message-ID: <582466.patch.1644a9b8fc93@nixpkgs.nixlore.dev>
In-Reply-To: <582466@nixpkgs.nixlore.dev>
References: <582466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582466/commits/1644a9b8fc93c48685bb90db50852e53aafbc47a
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
