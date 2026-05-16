From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reprepro: 5.4.7 -> 5.4.8
Date: Sat, 16 May 2026 12:43:20 +0000
Message-ID: <520894.patch.bf58d07bd986@nixpkgs.nixlore.dev>
In-Reply-To: <520894@nixpkgs.nixlore.dev>
References: <520894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520894/commits/bf58d07bd98610d49e2d4271295847e36ade31b0
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reprepro/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reprepro/package.nix b/pkgs/by-name/re/reprepro/package.nix
index fdc17da02cf3..9994497a538a 100644
--- a/pkgs/by-name/re/reprepro/package.nix
+++ b/pkgs/by-name/re/reprepro/package.nix
@@ -11,18 +11,22 @@
   libarchive,
   xz,
   zlib,
+  gcc14Stdenv,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+let
+  theStdenv = if stdenv.isDarwin then gcc14Stdenv else stdenv;
+in
+theStdenv.mkDerivation (finalAttrs: {
   pname = "reprepro";
-  version = "5.4.7";
+  version = "5.4.8";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "debian";
     repo = "reprepro";
     tag = "reprepro-${finalAttrs.version}";
-    hash = "sha256-bGfVWOmcXvaE+t9jiZFrnaUTKVPJqGqbPFyThhKK8gQ=";
+    hash = "sha256-qHqRLWRbSwmpKkUQ8JenUo+CY91EY/h4yHHmq4TacMg=";
   };
 
   buildInputs = [
