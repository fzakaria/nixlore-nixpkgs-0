From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wand: fix tests with ImageMagick 7.1.2-36
Date: Mon, 16 Nov 2026 19:32:07 +0000
Message-ID: <589136.patch.e73a2038455a@nixpkgs.nixlore.dev>
In-Reply-To: <589136@nixpkgs.nixlore.dev>
References: <589136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589136/commits/e73a2038455a2f36aa95976759fdd7ef8c0e9285
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wand/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/wand/default.nix b/pkgs/development/python-modules/wand/default.nix
index f12f3643ae2c..270d80a96412 100644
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
     hash = "sha256-1ZkvJxlv47rQ2BOBnEWPczcjIM2muywemrxwY2ZN2UA=";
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
