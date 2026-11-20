From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wand: fix tests with ImageMagick 7.1.2-36
Date: Fri, 20 Nov 2026 05:33:46 +0000
Message-ID: <590740.patch.7774d2ac1254@nixpkgs.nixlore.dev>
In-Reply-To: <590740@nixpkgs.nixlore.dev>
References: <590740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590740/commits/7774d2ac1254609dd338fbe48ac4d7153a57e748
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e73a2038455a2f36aa95976759fdd7ef8c0e9285)
---
 pkgs/development/python-modules/wand/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/wand/default.nix b/pkgs/development/python-modules/wand/default.nix
index 7a3212a78742..2395c8765723 100644
--- a/pkgs/development/python-modules/wand/default.nix
+++ b/pkgs/development/python-modules/wand/default.nix
@@ -3,6 +3,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   imagemagickBig,
   pytestCheckHook,
   setuptools,
@@ -20,6 +21,18 @@ buildPythonPackage rec {
     hash = "sha256-SigXdX4sfw0nKYvIu/Jsoj+RBmcoHAGCFRA8t7gc+3s=";
   };
 
+  patches = [
+    # https://github.com/emcconville/wand/issues/691
+    (fetchpatch {
+      url = "https://github.com/emcconville/wand/commit/e194860e5264d8202d4ecb31002a001b3b386bd5.patch";
+      excludes = [
+        "pyproject.toml"
+        "wand/version.py"
+      ];
+      hash = "sha256-BvoIlAatTNrvJoE6y7kiuh7yXaKneuIzBHSF3nuEZWs=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace wand/api.py --replace-fail \
       "magick_home = os.environ.get('MAGICK_HOME')" \
