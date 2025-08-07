From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fixup! python3Packages.ufo2ft: 3.5.1 -> 3.6.0
Date: Thu, 07 Aug 2025 22:41:42 +0000
Message-ID: <431868.patch.6df1c3689c2f@nixpkgs.nixlore.dev>
In-Reply-To: <431868@nixpkgs.nixlore.dev>
References: <431868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431868/commits/6df1c3689c2f5484773e47e0cca7505d6582cd70
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop released patch
---
 pkgs/development/python-modules/ufo2ft/default.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/development/python-modules/ufo2ft/default.nix b/pkgs/development/python-modules/ufo2ft/default.nix
index f3f5706cb43c..871fb640c09f 100644
--- a/pkgs/development/python-modules/ufo2ft/default.nix
+++ b/pkgs/development/python-modules/ufo2ft/default.nix
@@ -15,7 +15,6 @@
   skia-pathops,
   syrupy,
   ufolib2,
-  fetchpatch,
 }:
 
 buildPythonPackage rec {
@@ -30,16 +29,6 @@ buildPythonPackage rec {
     hash = "sha256-hKqTjD8cTgyxHZnaojPAT5JY11okvLiNOnemoULnpmw=";
   };
 
-  patches = [
-    # Unreleased patch for fonttools >= 4.58.5
-    # https://github.com/googlefonts/ufo2ft/issues/920
-    (fetchpatch {
-      name = "ufo2ft-fonttools-4.58.5.patch";
-      url = "https://github.com/googlefonts/ufo2ft/commit/5ca4800ef39167c377fc669b41e146520cfa641b.patch";
-      hash = "sha256-7hEO6D7LK+LxTK1jcaC8kLw/9ZOOpr41qFysLrZBZ4M=";
-    })
-  ];
-
   build-system = [
     setuptools-scm
   ];
