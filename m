From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] git-latexdiff: 1.6.0 -> 1.7.1
Date: Thu, 20 Nov 2025 06:44:31 +0000
Message-ID: <463389.patch.5fe88ae4bd86@nixpkgs.nixlore.dev>
In-Reply-To: <463389@nixpkgs.nixlore.dev>
References: <463389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463389/commits/5fe88ae4bd86b39e037dd09ad5ba18833d9bf33f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/git-latexdiff/git-latexdiff/-/compare/1.6.0...1.7.1
---
 pkgs/by-name/gi/git-latexdiff/package.nix       |  6 ++----
 .../by-name/gi/git-latexdiff/version-test.patch | 17 -----------------
 2 files changed, 2 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/by-name/gi/git-latexdiff/version-test.patch

diff --git a/pkgs/by-name/gi/git-latexdiff/package.nix b/pkgs/by-name/gi/git-latexdiff/package.nix
index fd181fe4a084..69acfd533d9e 100644
--- a/pkgs/by-name/gi/git-latexdiff/package.nix
+++ b/pkgs/by-name/gi/git-latexdiff/package.nix
@@ -11,18 +11,16 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.6.0";
+  version = "1.7.1";
   pname = "git-latexdiff";
 
   src = fetchFromGitLab {
     repo = "git-latexdiff";
     owner = "git-latexdiff";
     tag = finalAttrs.version;
-    hash = "sha256-DMoGEbCBuqUGjbna3yDpD4WNTikPudYRD4Wy1pPG2mw=";
+    hash = "sha256-ocEDds1vAnaj84YiAez150OZV82w3NlsgXoxNbUGW/Q=";
   };
 
-  patches = [ ./version-test.patch ];
-
   postPatch = ''
     substituteInPlace git-latexdiff \
       --replace-fail "@GIT_LATEXDIFF_VERSION@" "v${finalAttrs.version}"
diff --git a/pkgs/by-name/gi/git-latexdiff/version-test.patch b/pkgs/by-name/gi/git-latexdiff/version-test.patch
deleted file mode 100644
index 243bd90f9005..000000000000
--- a/pkgs/by-name/gi/git-latexdiff/version-test.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-Fix for https://gitlab.com/git-latexdiff/git-latexdiff/issues/7
----
---- src/git-latexdiff	2016-01-26 14:04:54.338568955 +0100
-+++ src/git-latexdiff	2016-01-26 14:40:23.700381943 +0100
-@@ -44,11 +44,7 @@
- git_latexdiff_version='@GIT_LATEXDIFF_VERSION@'
-
- git_latexdiff_compute_version () {
--    if [ "$git_latexdiff_version" = '@GIT_LATEXDIFF''_VERSION@' ]; then
--	(cd "$(dirname "$0")" && git describe --tags HEAD 2>/dev/null || echo 'Unknown version')
--    else
--	echo "$git_latexdiff_version"
--    fi
-+    echo "$git_latexdiff_version"
- }
-
- usage () {
