From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages: opentype-feature-freezer: 1.0.1 -> 1.32.3
Date: Mon, 20 Jul 2026 19:26:42 +0000
Message-ID: <543952.patch.fe7386bbc1de@nixpkgs.nixlore.dev>
In-Reply-To: <543952@nixpkgs.nixlore.dev>
References: <543952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543952/commits/fe7386bbc1deaa64dc2b2a27b5063270c1a1e78d
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentype-feature-freezer/default.nix        | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/opentype-feature-freezer/default.nix b/pkgs/development/python-modules/opentype-feature-freezer/default.nix
index 4b5a23a0052b..57b0e34a41bd 100644
--- a/pkgs/development/python-modules/opentype-feature-freezer/default.nix
+++ b/pkgs/development/python-modules/opentype-feature-freezer/default.nix
@@ -5,26 +5,30 @@
   gitUpdater,
   pytestCheckHook,
   fonttools,
+  hatch-vcs,
   hatchling,
   biplist,
 }:
 
 buildPythonPackage rec {
   pname = "opentype-feature-freezer";
-  version = "1.0.1";
+  version = "1.32.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "twardoch";
     repo = "fonttools-opentype-feature-freezer";
     tag = "v${version}";
-    hash = "sha256-8aJYQyUpcEOyzVHZ0LXfGJ1Tsxe5HICcfkFUdsI+/GI=";
+    hash = "sha256-uwU9lsTK6XlKwar46DLTzjwtD/zQDJnC+Kq/sVNCNE0=";
   };
 
   build-system = [
+    hatch-vcs
     hatchling
   ];
 
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
   dependencies = [ fonttools ];
 
   nativeCheckInputs = [
@@ -41,15 +45,6 @@ buildPythonPackage rec {
     "app/OTFeatureFreezer.py"
   ];
 
-  disabledTests = [
-    # File not found
-    "test_freeze"
-    # AssertionError: assert '' == '# Scripts an...m,pnum,tnum\n'
-    "test_report"
-    # assert False
-    "test_warn_substituting_glyphs_without_unicode"
-  ];
-
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
