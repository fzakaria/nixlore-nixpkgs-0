From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.scikit-learn: backport fix for HTML repr performance
Date: Fri, 04 Sep 2026 15:24:11 +0000
Message-ID: <559933.patch.2d1f56b6c1f8@nixpkgs.nixlore.dev>
In-Reply-To: <559933@nixpkgs.nixlore.dev>
References: <559933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559933/commits/2d1f56b6c1f8f317ae9958db411826f40dc02ec7
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports scikit-learn/scikit-learn#34362, which fixes sluggish HTML
representation of estimators with many features. The fix landed after
the 1.9.0 release; drop the patch once we update to the version that
includes it.

Assisted-by: Claude Sonnet 4.6 <noreply@anthropic.com>
---
 .../python-modules/scikit-learn/default.nix           | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
index 1ce36ba3cd71..e0991ae329e4 100644
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -3,6 +3,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
 
   # build-system
   cython,
@@ -35,6 +36,16 @@ buildPythonPackage rec {
     hash = "sha256-iDMmaYnTpREBeKn64weDZ1Rgck0OHvsTsUkB0sZgxVc=";
   };
 
+  patches = [
+    # Fix HTML display performance when user has many features
+    # https://github.com/scikit-learn/scikit-learn/pull/34362
+    # TODO: remove when updating to the next release.
+    (fetchpatch {
+      url = "https://github.com/scikit-learn/scikit-learn/commit/aeadb51af96556dd0f884c0037c9dc9993449538.patch";
+      hash = "sha256-J7igLpK8pdcbgMwxFqaAGDEwm87VrLHb+ckg/pEh6IY=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace meson.build --replace-fail \
       "run_command('sklearn/_build_utils/version.py', check: true).stdout().strip()," \
