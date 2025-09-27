From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-fibers: 1.3.1 -> 1.4.1
Date: Sat, 27 Sep 2025 10:41:57 +0000
Message-ID: <446612.patch.1459eaef8e92@nixpkgs.nixlore.dev>
In-Reply-To: <446612@nixpkgs.nixlore.dev>
References: <446612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446612/commits/1459eaef8e9236c2949df897fa05d1aa6ec96dbc
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch to finalAttrs pattern
- Switch to Codeberg upstream

Changes: https://codeberg.org/fibers/fibers/releases/tag/v1.4.0
         https://codeberg.org/fibers/fibers/releases/tag/v1.4.1
---
 pkgs/by-name/gu/guile-fibers/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gu/guile-fibers/package.nix b/pkgs/by-name/gu/guile-fibers/package.nix
index a2a6468941dd..1e5e22c50006 100644
--- a/pkgs/by-name/gu/guile-fibers/package.nix
+++ b/pkgs/by-name/gu/guile-fibers/package.nix
@@ -1,23 +1,23 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromGitea,
   autoreconfHook,
   guile,
   libevent,
   pkg-config,
   texinfo,
 }:
-
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "guile-fibers";
-  version = "1.3.1";
+  version = "1.4.1";
 
-  src = fetchFromGitHub {
-    owner = "wingo";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "fibers";
     repo = "fibers";
-    rev = "v${version}";
-    hash = "sha256-jJKA5JEHsmqQ/IKb1aNmOtoVaGKNjcgTKyo5VCiJbXM=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-y+61jBQHDznWsq3EYnyCkqBo9lM/EPOraUxLd0fu1pc=";
   };
 
   strictDeps = true;
@@ -39,10 +39,10 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    homepage = "https://github.com/wingo/fibers";
+    homepage = "https://codeberg.org/fibers/fibers";
     description = "Concurrent ML-like concurrency for Guile";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ vyp ];
     platforms = guile.meta.platforms;
   };
-}
+})
