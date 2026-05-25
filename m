From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enca: 1.19 -> 1.22
Date: Mon, 25 May 2026 23:14:00 +0000
Message-ID: <524237.patch.dd053dc7d137@nixpkgs.nixlore.dev>
In-Reply-To: <524237@nixpkgs.nixlore.dev>
References: <524237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524237/commits/dd053dc7d137c22ef83abb88205d91fb63c9b661
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Project-OSS-Revival/enca/compare/1.19...1.22

Changelog: https://github.com/Project-OSS-Revival/enca/blob/1.22/ChangeLog
---
 pkgs/by-name/en/enca/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/en/enca/package.nix b/pkgs/by-name/en/enca/package.nix
index 72ca0eb3f2a1..04bd061c095a 100644
--- a/pkgs/by-name/en/enca/package.nix
+++ b/pkgs/by-name/en/enca/package.nix
@@ -1,18 +1,20 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   libiconv,
   recode,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "enca";
-  version = "1.19";
+  version = "1.22";
 
-  src = fetchurl {
-    url = "https://dl.cihar.com/enca/enca-${finalAttrs.version}.tar.xz";
-    sha256 = "1f78jmrggv3jymql8imm5m9yc8nqjw5l99mpwki2245l8357wj1s";
+  src = fetchFromGitHub {
+    owner = "Project-OSS-Revival";
+    repo = "enca";
+    tag = finalAttrs.version;
+    hash = "sha256-TMWAGT3iY/ND8pB4THU4PbBGpb8EfT6z+peT8T6mp4o=";
   };
 
   buildInputs = [
@@ -21,8 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
+    changelog = "https://github.com/Project-OSS-Revival/enca/blob/${finalAttrs.src.tag}/ChangeLog";
     description = "Detects the encoding of text files and reencodes them";
-
+    homepage = "https://cihar.com/software/enca/";
     longDescription = ''
       Enca detects the encoding of text files, on the basis of knowledge
       of their language. It can also convert them to other encodings,
