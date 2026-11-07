From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hentai-at-home: 1.6.5 -> 1.6.6
Date: Sat, 07 Nov 2026 19:27:52 +0000
Message-ID: <584654.patch.d454fe8b330e@nixpkgs.nixlore.dev>
In-Reply-To: <584654@nixpkgs.nixlore.dev>
References: <584654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584654/commits/d454fe8b330e7510e200cea853a82d5a31ae5d83
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://forums.e-hentai.org/index.php?showtopic=234458
(cherry picked from commit 15191bd2085ec0bdf28731874f48aa9c554a7b25)
---
 pkgs/by-name/he/hentai-at-home/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/he/hentai-at-home/package.nix b/pkgs/by-name/he/hentai-at-home/package.nix
index 7dfb5ac2f0db..aa30174377ac 100644
--- a/pkgs/by-name/he/hentai-at-home/package.nix
+++ b/pkgs/by-name/he/hentai-at-home/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
   stdenvNoCC,
-  fetchzip,
+  fetchurl,
+  unzip,
   jdk_headless,
   makeWrapper,
   buildPackages,
@@ -9,15 +10,18 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "hentai-at-home";
-  version = "1.6.5";
+  version = "1.6.6";
 
-  src = fetchzip {
-    url = "https://repo.e-hentai.org/hath/HentaiAtHome_${finalAttrs.version}_src.zip";
-    hash = "sha512-oKyvzHZTPwSTcjsNOQ0LIl6rV+b7JDnuWbYKFogWWkyKcR/xDcNPNhUrKv8QLH6a1AQ2T8DYkxcJYnjhgsaovA==";
-    stripRoot = false;
+  src = fetchurl {
+    url = "https://upld.e-hentai.org/hath/HentaiAtHome_${finalAttrs.version}_src.zip";
+    # sha256 from upstream: https://e-hentai.org/hentaiathome.php
+    hash = "sha256-WyfjAC4d6OHTaKKU0koLac89wcvJchxlySt1DmUoGoc=";
   };
 
+  sourceRoot = ".";
+
   nativeBuildInputs = [
+    unzip
     jdk_headless
     makeWrapper
   ];
