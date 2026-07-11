From: "god464" <god464@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] astro-language-server: pin pnpm version
Date: Sat, 11 Jul 2026 02:21:05 +0000
Message-ID: <540588.patch.7c26d4c7f959@nixpkgs.nixlore.dev>
In-Reply-To: <540588@nixpkgs.nixlore.dev>
References: <540588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540588/commits/7c26d4c7f95966dfac0bc57a013bd34d413ce2cd
X-GitHub-Login: god464
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/astro-language-server/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
index 0c1637b39823..46efa9f3d2ec 100644
--- a/pkgs/by-name/as/astro-language-server/package.nix
+++ b/pkgs/by-name/as/astro-language-server/package.nix
@@ -2,12 +2,15 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pnpm,
+  pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
   nodejs,
   nix-update-script,
 }:
+let
+  pnpm = pnpm_11;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "astro-language-server";
   version = "2.16.11";
@@ -29,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
       src
       pnpmWorkspaces
       ;
+    inherit pnpm;
 
     # pnpm 11 stores state in a SQLite binary, fetcherVersion = 4 dumps it to a deterministic SQL text file
     fetcherVersion = 4;
@@ -41,8 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm
   ];
 
-  buildInputs = [ nodejs ];
-
   buildPhase = ''
     runHook preBuild
 
