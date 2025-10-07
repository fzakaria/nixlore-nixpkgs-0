From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: add shebang fixup hook
Date: Tue, 07 Oct 2025 03:28:18 +0000
Message-ID: <449340.patch.4a84527eb681@nixpkgs.nixlore.dev>
In-Reply-To: <449340@nixpkgs.nixlore.dev>
References: <449340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449340/commits/4a84527eb68124a4f6b7f5193ee15b277972c2f1
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/default.nix     | 11 ++++++++
 .../hooks/python-shebangs-fixup-hook.sh       | 26 +++++++++++++++++++
 .../python/mk-python-derivation.nix           |  4 +++
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/hooks/python-shebangs-fixup-hook.sh

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index b3c97de30317..af4f86b473d0 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -345,6 +345,17 @@ in
     } ./python-imports-check-hook.sh
   ) { };
 
+  pythonShebangsFixupHook = callPackage (
+    { makePythonHook, buildPackages }:
+    makePythonHook {
+      name = "python-shebangs-fixup-hook.sh";
+      substitutions = {
+        inherit pythonOnBuildForHost python;
+        inherit (buildPackages) gnugrep;
+      };
+    } ./python-shebangs-fixup-hook.sh
+  ) { };
+
   pythonNamespacesHook = callPackage (
     { makePythonHook, buildPackages }:
     makePythonHook {
diff --git a/pkgs/development/interpreters/python/hooks/python-shebangs-fixup-hook.sh b/pkgs/development/interpreters/python/hooks/python-shebangs-fixup-hook.sh
new file mode 100644
index 000000000000..73a73052e2d8
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/python-shebangs-fixup-hook.sh
@@ -0,0 +1,26 @@
+# shellcheck shell=bash
+
+# Setup hook for fixing Python shebangs
+# Many python packages have shell scripts which end up using the pythonOnBuildForHost interpreter.
+# This shell hook goes through the outputs and changes it from the pythonOnBuildForHost to python built for the target platform.
+echo "Sourcing python-shebangs-fixup-hook.sh"
+
+pythonFixShebangs() {
+    local output="$1"
+
+    for path in $(@gnugrep@/bin/grep -l -r '#!@pythonOnBuildForHost@' "$output"); do
+      sed -i 's|@pythonOnBuildForHost@|@python@|g' "$path"
+    done
+}
+
+pythonShebangsFixupPhase() {
+    echo "Executing pythonShebangsFixupHook"
+
+    for output in $(getAllOutputNames); do pythonFixShebangs "$output" done
+
+    echo "Finished executing pythonShebangsFixupHook"
+}
+
+if [[ -z "${dontFixupPythonShebangs-}" ]]; then
+    postFixupHooks+=(pythonShebangsFixupPhase)
+fi
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index b3ef73804311..07bbe80a4d12 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -16,6 +16,7 @@
   pypaInstallHook,
   pythonCatchConflictsHook,
   pythonImportsCheckHook,
+  pythonShebangsFixupHook,
   pythonNamespacesHook,
   pythonOutputDistHook,
   pythonRelaxDepsHook,
@@ -362,6 +363,9 @@ let
         # This is a test, however, it should be ran independent of the checkPhase and checkInputs
         pythonImportsCheckHook
       ]
+      ++ optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+        pythonShebangsFixupHook
+      ]
       ++ optionals (python.pythonAtLeast "3.3") [
         # Optionally enforce PEP420 for python3
         pythonNamespacesHook
