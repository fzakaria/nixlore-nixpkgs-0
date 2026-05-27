From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fltk_1_4: 1.4.4 -> 1.4.5
Date: Wed, 27 May 2026 18:02:29 +0000
Message-ID: <524943.patch.8d04d6c3f921@nixpkgs.nixlore.dev>
In-Reply-To: <524943@nixpkgs.nixlore.dev>
References: <524943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524943/commits/8d04d6c3f9215d1bd3bd44946810032b69056c80
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fltk/fltk/compare/release-1.4.4...release-1.4.5

Changelog: https://github.com/fltk/fltk/blob/release-1.4.5/CHANGES.txt
---
 pkgs/by-name/fl/fltk_1_4/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fltk_1_4/package.nix b/pkgs/by-name/fl/fltk_1_4/package.nix
index e338af205131..57d9b9d87805 100644
--- a/pkgs/by-name/fl/fltk_1_4/package.nix
+++ b/pkgs/by-name/fl/fltk_1_4/package.nix
@@ -56,13 +56,13 @@ assert withWayland -> withCairo;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fltk";
-  version = "1.4.4";
+  version = "1.4.5";
 
   src = fetchFromGitHub {
     owner = "fltk";
     repo = "fltk";
-    rev = "release-${finalAttrs.version}";
-    hash = "sha256-xba9uiiwQhM4a3Rf4PoGshY3mUKZrcsm+Iv7qnE2sEA=";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-8Go/UNuZ1LEn8BniAyBbAPk7jdvSs5QvXxin9LAFvhU=";
   };
 
   outputs = [ "out" ] ++ lib.optional withExamples "bin" ++ lib.optional withDocs "doc";
@@ -211,6 +211,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
+    changelog = "https://github.com/fltk/fltk/blob/${finalAttrs.src.tag}/CHANGES.txt";
     description = "C++ cross-platform lightweight GUI library";
     homepage = "https://www.fltk.org";
     platforms = lib.platforms.unix;
