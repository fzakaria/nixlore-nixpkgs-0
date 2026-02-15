From: "Alba Mendez" <me@alba.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pev: 0-unstable-2020-05-23 -> 0.85.1
Date: Sun, 15 Feb 2026 18:14:13 +0000
Message-ID: <490775.patch.df56366f0540@nixpkgs.nixlore.dev>
In-Reply-To: <490775@nixpkgs.nixlore.dev>
References: <490775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490775/commits/df56366f05402351c2ec7b80afa9f5d1b5877fa0
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream renamed the repository to peread and placed it under a GitHub org

https://github.com/mentebinaria/readpe/wiki/Changelog
https://github.com/mentebinaria/readpe/releases
---
 pkgs/by-name/pe/pev/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pe/pev/package.nix b/pkgs/by-name/pe/pev/package.nix
index 15e8c081ed7f..c5e12ba2e161 100644
--- a/pkgs/by-name/pe/pev/package.nix
+++ b/pkgs/by-name/pe/pev/package.nix
@@ -5,16 +5,15 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pev";
-  version = "0-unstable-2020-05-23";
+  version = "0.85.1";
 
   src = fetchFromGitHub {
-    owner = "merces";
-    repo = "pev";
-    rev = "beec2b4f09585fea919ed41ce466dee06be0b6bf";
-    hash = "sha256-HrMbk9YbuqkoBBM7+rfXpqVEnd1rDl2rMePdcfU1WDg=";
-    fetchSubmodules = true;
+    owner = "mentebinaria";
+    repo = "readpe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-e9omL/HSlzBkJSUnjw271hmXGhasZlWw9X8P8ohoRi0=";
   };
 
   buildInputs = [ openssl ];
@@ -27,9 +26,10 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Full-featured, open source, multiplatform command line toolkit to work with PE (Portable Executables) binaries";
-    homepage = "https://pev.sourceforge.net/";
+    homepage = "https://pev.sourceforge.io/";
     license = lib.licenses.gpl2;
+    mainProgram = "readpe";
     maintainers = with lib.maintainers; [ jeschli ];
     platforms = lib.platforms.linux;
   };
-}
+})
