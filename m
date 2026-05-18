From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plutosvg: 0.0.7 -> 0.0.8
Date: Mon, 18 May 2026 15:05:59 +0000
Message-ID: <521613.patch.bf64a04edf28@nixpkgs.nixlore.dev>
In-Reply-To: <521613@nixpkgs.nixlore.dev>
References: <521613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521613/commits/bf64a04edf28d019b5dcc42cc09b6d06d5844942
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/pl/plutosvg/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pl/plutosvg/package.nix b/pkgs/by-name/pl/plutosvg/package.nix
index b2f9bd0f5aab..06646aa52a16 100644
--- a/pkgs/by-name/pl/plutosvg/package.nix
+++ b/pkgs/by-name/pl/plutosvg/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   nix-update-script,
   validatePkgConfig,
   testers,
@@ -14,13 +13,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "plutosvg";
-  version = "0.0.7";
+  version = "0.0.8";
 
   src = fetchFromGitHub {
     owner = "sammycage";
     repo = "plutosvg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4JLk4+O9Tf8CGxMP0aDN70ak/8teZH3GWBWlrIkPQm4=";
+    hash = "sha256-+Fo1B9jH/jjcSkrW5Hm6giIYm7zYh7puFFhC6er7XIM=";
   };
 
   outputs = [
@@ -31,11 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # https://github.com/sammycage/plutosvg/pull/29
     ./0001-Emit-correct-pkg-config-file-if-paths-are-absolute.patch
-    # https://github.com/sammycage/plutosvg/pull/31
-    (fetchpatch {
-      url = "https://github.com/sammycage/plutosvg/commit/17d60020e0b24299fae0e7df37637448b3b51488.patch";
-      hash = "sha256-hY25ttsLQwvtQmDeOGSoCVDy34GUA0tNai/L3wpmPUo=";
-    })
   ];
 
   nativeBuildInputs = [
