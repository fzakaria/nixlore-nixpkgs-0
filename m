From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] khal: 0.13.0 -> 0.14.0
Date: Tue, 24 Mar 2026 18:19:50 +0000
Message-ID: <503114.patch.7d0d42afb8dd@nixpkgs.nixlore.dev>
In-Reply-To: <503114@nixpkgs.nixlore.dev>
References: <503114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503114/commits/7d0d42afb8ddbbc60e00294b5baed2ea0de0ca84
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://khal.readthedocs.io/en/v0.14.0/changelog.html#id2
---
 pkgs/by-name/kh/khal/package.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/kh/khal/package.nix b/pkgs/by-name/kh/khal/package.nix
index b9484eeaf8e0..f7fe9c68e474 100644
--- a/pkgs/by-name/kh/khal/package.nix
+++ b/pkgs/by-name/kh/khal/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   glibcLocales,
   installShellFiles,
   python3Packages,
@@ -11,25 +10,16 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "khal";
-  version = "0.13.0";
+  version = "0.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pimutils";
     repo = "khal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pbBdScyYQMdT2NjCk2dKPkR75Zcizzco2IkXpHkgPR8=";
+    hash = "sha256-ltb2c9p/kD0PtYnLxRIm/SNlg+W+Vca6JSA7BahZ9uQ=";
   };
 
-  patches = [
-    # https://github.com/pimutils/khal/pull/1418/
-    (fetchpatch {
-      name = "fix_calendar_popup";
-      url = "https://github.com/pimutils/khal/commit/3fadf020bb65c9c95bba46b5d3695c2565cceacd.patch";
-      hash = "sha256-KhqP0RLLOXm1d/4rCVAb5f7v0q7N0/U2iM23+TcnJhY=";
-    })
-  ];
-
   build-system = with python3Packages; [
     setuptools
     setuptools-scm
@@ -40,7 +30,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     installShellFiles
     sphinxHook
     python3Packages.sphinx-rtd-theme
-    python3Packages.sphinxcontrib-newsfeed
+    python3Packages.sphinxfeed-lsaffre
   ];
 
   dependencies = with python3Packages; [
