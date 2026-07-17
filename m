From: "DataHearth" <dev@antoine-langlois.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dvr-scan: pin scenedetect to 0.6
Date: Fri, 17 Jul 2026 09:12:26 +0000
Message-ID: <542867.patch.3aee1d31f97c@nixpkgs.nixlore.dev>
In-Reply-To: <542867@nixpkgs.nixlore.dev>
References: <542867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542867/commits/3aee1d31f97c8e5c29eccd81373e57642ef00658
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scenedetect 0.7 is a breaking API change and dvr-scan 1.8.2 only supports
the 0.6 series; upstream's 0.7 support lands only in the unreleased 2.0
branch. Add a scenedetect_0_6 package and point dvr-scan at it until a
compatible dvr-scan release is available.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/dv/dvr-scan/package.nix          |  5 +-
 .../python-modules/scenedetect/0.6.nix        | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 3 files changed, 85 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/scenedetect/0.6.nix

diff --git a/pkgs/by-name/dv/dvr-scan/package.nix b/pkgs/by-name/dv/dvr-scan/package.nix
index 5dde8095b105..62cae1c8db5e 100644
--- a/pkgs/by-name/dv/dvr-scan/package.nix
+++ b/pkgs/by-name/dv/dvr-scan/package.nix
@@ -27,7 +27,10 @@ python3Packages.buildPythonApplication rec {
     opencv-contrib-python
     pillow
     platformdirs
-    scenedetect
+    # dvr-scan 1.8.2 is incompatible with scenedetect 0.7 (breaking API change);
+    # upstream's 0.7 support only lands in the unreleased 2.0 branch. Pin to 0.6
+    # until a compatible dvr-scan release is available.
+    scenedetect_0_6
     screeninfo
     tqdm
 
diff --git a/pkgs/development/python-modules/scenedetect/0.6.nix b/pkgs/development/python-modules/scenedetect/0.6.nix
new file mode 100644
index 000000000000..a0c691a187db
--- /dev/null
+++ b/pkgs/development/python-modules/scenedetect/0.6.nix
@@ -0,0 +1,77 @@
+# scenedetect 0.7 is a breaking API change. dvr-scan 1.8.2 (the latest release) is
+# only compatible with the 0.6 series; upstream migrated to scenedetect 0.7 on the
+# unreleased 2.0 branch. This pin keeps dvr-scan building until dvr-scan 2.0 is
+# released, at which point this file and the scenedetect_0_6 alias can be removed.
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  av,
+  click,
+  numpy,
+  pytestCheckHook,
+  opencv-python,
+  platformdirs,
+  tqdm,
+  versionCheckHook,
+}:
+let
+  testsResources = fetchFromGitHub {
+    owner = "Breakthrough";
+    repo = "PySceneDetect";
+    rev = "94389267a344785643980a2e0bb18179dcca01d3";
+    hash = "sha256-7ws7F7CkEJAa0PgfMEOwnpF4Xl2BQCn9+qFQb5MMlZ0=";
+  };
+in
+buildPythonPackage (finalAttrs: {
+  pname = "scenedetect";
+  version = "0.6.7.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Breakthrough";
+    repo = "PySceneDetect";
+    tag = "v${finalAttrs.version}-release";
+    hash = "sha256-bLR04wn4O23fHC12ZvWwDI7gLGvMhm+YnBOy4zYMPSM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "click"
+  ];
+  dependencies = [
+    av
+    click
+    numpy
+    opencv-python
+    platformdirs
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "scenedetect" ];
+
+  preCheck = ''
+    cp -r ${testsResources}/tests/resources tests/
+    chmod -R +w tests/resources
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "Python and OpenCV-based scene cut/transition detection program & library";
+    homepage = "https://www.scenedetect.com";
+    changelog = "https://github.com/Breakthrough/PySceneDetect/releases/tag/${finalAttrs.src.tag}";
+    mainProgram = "scenedetect";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ DataHearth ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 115f30770f75..6daa0bee507c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18169,6 +18169,10 @@ self: super: with self; {
 
   scenedetect = callPackage ../development/python-modules/scenedetect { };
 
+  # Kept for dvr-scan, which is not yet compatible with scenedetect 0.7. Remove
+  # once dvr-scan is updated to a release that supports scenedetect 0.7.
+  scenedetect_0_6 = callPackage ../development/python-modules/scenedetect/0.6.nix { };
+
   schedula = callPackage ../development/python-modules/schedula { };
 
   schedule = callPackage ../development/python-modules/schedule { };
