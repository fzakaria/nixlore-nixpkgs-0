From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httrack: 3.50.1 -> 3.50.3
Date: Sat, 19 Sep 2026 12:47:38 +0000
Message-ID: <564909.patch.1cb6ef11a9d3@nixpkgs.nixlore.dev>
In-Reply-To: <564909@nixpkgs.nixlore.dev>
References: <564909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564909/commits/1cb6ef11a9d327141e8f0513543a6c8c5869a2de
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httrack/package.nix | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ht/httrack/package.nix b/pkgs/by-name/ht/httrack/package.nix
index 9ef37a297101..14333ffdaf45 100644
--- a/pkgs/by-name/ht/httrack/package.nix
+++ b/pkgs/by-name/ht/httrack/package.nix
@@ -1,31 +1,21 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchurl,
   zlib,
   openssl,
   libiconv,
-  autoreconfHook,
-  autoconf-archive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.50.1";
   pname = "httrack";
+  version = "3.50.3";
 
-  src = fetchFromGitHub {
-    owner = "xroche";
-    repo = "httrack";
-    tag = finalAttrs.version;
-    hash = "sha256-n3myEvrlICMMLvI6YHKw8BIryHZzCyadIpZylpHM9M4=";
-    fetchSubmodules = true;
+  src = fetchurl {
+    url = "https://github.com/xroche/httrack/releases/download/${finalAttrs.version}/httrack-${finalAttrs.version}.tar.gz";
+    hash = "sha256-ZE1OwOSK1ZbazX+AF7aNij8d/BQChLQStTCG59FmTp0=";
   };
 
-  nativeBuildInputs = [
-    autoreconfHook
-    autoconf-archive
-  ];
-
   buildInputs = [
     libiconv
     openssl
@@ -35,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Easy-to-use offline browser / website mirroring utility";
     homepage = "https://www.httrack.com";
-    changelog = "https://github.com/xroche/httrack/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/xroche/httrack/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ tbutter ];
     platforms = with lib.platforms; unix;
