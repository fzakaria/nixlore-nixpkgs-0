From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wand: 0.7.2 -> 0.7.3
Date: Tue, 24 Nov 2026 18:56:16 +0000
Message-ID: <592678.patch.031d074192bf@nixpkgs.nixlore.dev>
In-Reply-To: <592678@nixpkgs.nixlore.dev>
References: <592678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592678/commits/031d074192bf5b309c44c66d455b952020a22ffd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/emcconville/wand/compare/0.7.2...0.7.3

Changelog: https://docs.wand-py.org/en/0.7.3/changes.html
---
 .../development/python-modules/wand/default.nix | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/wand/default.nix b/pkgs/development/python-modules/wand/default.nix
index 270d80a96412..1634d454b461 100644
--- a/pkgs/development/python-modules/wand/default.nix
+++ b/pkgs/development/python-modules/wand/default.nix
@@ -3,7 +3,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   imagemagickBig,
   pytestCheckHook,
   setuptools,
@@ -11,28 +10,16 @@
 
 buildPythonPackage rec {
   pname = "wand";
-  version = "0.7.2";
+  version = "0.7.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "emcconville";
     repo = "wand";
     tag = version;
-    hash = "sha256-1ZkvJxlv47rQ2BOBnEWPczcjIM2muywemrxwY2ZN2UA=";
+    hash = "sha256-Ckoa1d9Nh5tSQVmrcCkI/Xn/dEYaj/6gyMPnmO/Joao=";
   };
 
-  patches = [
-    # https://github.com/emcconville/wand/issues/691
-    (fetchpatch {
-      url = "https://github.com/emcconville/wand/commit/e194860e5264d8202d4ecb31002a001b3b386bd5.patch";
-      excludes = [
-        "pyproject.toml"
-        "wand/version.py"
-      ];
-      hash = "sha256-BvoIlAatTNrvJoE6y7kiuh7yXaKneuIzBHSF3nuEZWs=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace wand/api.py --replace-fail \
       "magick_home = os.environ.get('MAGICK_HOME')" \
