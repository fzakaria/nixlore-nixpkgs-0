From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.scalene: 2.2.1 -> 2.4.0; unbreak build
Date: Thu, 12 Nov 2026 19:13:47 +0000
Message-ID: <587318.patch.a671155abb10@nixpkgs.nixlore.dev>
In-Reply-To: <587318@nixpkgs.nixlore.dev>
References: <587318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587318/commits/a671155abb106e828c7a11b1f255e3665c088317
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Devin SWE-2 High
---
 .../python-modules/scalene/default.nix        | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
index 67ff7b76f9c5..9062ecdcf42e 100644
--- a/pkgs/development/python-modules/scalene/default.nix
+++ b/pkgs/development/python-modules/scalene/default.nix
@@ -7,6 +7,7 @@
   cython,
   hypothesis,
   jinja2,
+  libunwind,
   numpy,
   nvidia-ml-py,
   psutil,
@@ -41,14 +42,14 @@ in
 
 buildPythonPackage (finalAttrs: {
   pname = "scalene";
-  version = "2.2.1";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "plasma-umass";
     repo = "scalene";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a8laU7w6DLNIxmfhis/PvYd0iQMSqiQ2j6WURbsWPxk=";
+    hash = "sha256-0PUG2Uw1eO0jvm8IRW5O4/xZsfIz1E8CyPvZfHi2Ndc=";
   };
 
   patches = [
@@ -69,6 +70,14 @@ buildPythonPackage (finalAttrs: {
     # Fix hash mismatch
     rm vendor/printf/printf.c
 
+    # Link against nixpkgs libunwind (shared) instead of the vendored static build
+    substituteInPlace GNUmakefile \
+      --replace-fail 'LIBUNWIND_TARGET := $(LIBUNWIND_LIB)' 'LIBUNWIND_TARGET :='
+    substituteInPlace setup.py \
+      --replace-fail 'libunwind_dir = path.join(path.dirname(__file__), "vendor", "libunwind")' 'libunwind_dir = "${lib.getDev libunwind}"' \
+      --replace-fail 'libs_dir = path.join(libunwind_dir, "src", ".libs")' 'libs_dir = "${libunwind}/lib"' \
+      --replace-fail 'extra_objects.append(path.join(libs_dir, "libunwind.a"))' 'libraries.extend([ "unwind-${stdenv.hostPlatform.linuxArch}", "unwind" ])'
+
     # Set correct sys.executable
     substituteInPlace tests/test_{multiprocessing_pool_spawn,on_off_windows}.py \
       --replace-fail "sys.executable" "\"${pythonPath}\""
@@ -80,6 +89,8 @@ buildPythonPackage (finalAttrs: {
     setuptools-scm
   ];
 
+  buildInputs = [ libunwind ];
+
   dependencies = [
     cloudpickle
     jinja2
@@ -120,9 +131,10 @@ buildPythonPackage (finalAttrs: {
     "tests/test_multiprocessing_spawn.py::TestSpawnModeIntegration"
   ];
 
-  # remove scalene directory to prevent pytest import confusion
+  # remove scalene python modules to prevent pytest import confusion,
+  # while keeping scalene-gui, whose sources tests inspect
   preCheck = ''
-    rm -rf scalene
+    rm -f scalene/*.py
   '';
 
   pythonImportsCheck = [ "scalene" ];
