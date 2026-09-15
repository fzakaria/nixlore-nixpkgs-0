From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] octoprint: add a passthru.tests.pluginsLoad regression test
Date: Tue, 15 Sep 2026 04:05:39 +0000
Message-ID: <563428.patch.21a2f8d883eb@nixpkgs.nixlore.dev>
In-Reply-To: <563428@nixpkgs.nixlore.dev>
References: <563428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563428/commits/21a2f8d883ebfe977ad6909ce0a8d697ba11801d
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every plugin in plugins.nix builds independently, but nothing checks
that OctoPrint's own plugin loader can actually import them: a plugin
can build fine and still be silently dropped at runtime by a missing
dependency or a stdlib module removed in a newer Python. Add a test
that builds an environment with every packaged plugin and asserts
octoprint.plugin.core.PluginManager can load all of them without
error.

This currently fails: displaylayerprogress, printtimegenius,
curaenginelegacy, firmwareupdater and prusaslicerthumbnails are all
broken on Python >= 3.13. The following commits fix each one.

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/package.nix         | 44 ++++++++++++++++---
 .../by-name/oc/octoprint/test-plugins-load.py | 32 ++++++++++++++
 2 files changed, 70 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/oc/octoprint/test-plugins-load.py

diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
index 3e486480f51b..041a4fc98fd3 100644
--- a/pkgs/by-name/oc/octoprint/package.nix
+++ b/pkgs/by-name/oc/octoprint/package.nix
@@ -214,14 +214,46 @@ let
             "tests/test_octoprint_setuptools.py" # fails due to distutils and python3.12
           ];
 
-          passthru = {
-            inherit (self) python;
-            updateScript = nix-update-script { };
-            tests = {
+          passthru =
+            let
               plugins = (callPackage ./plugins.nix { }) super self;
-              inherit (nixosTests) octoprint;
+              # buildPlugin is a function, not a plugin; the allowAliases
+              # entries are either a `throw` (removed plugin) or a duplicate
+              # of another attr, so none of these belong in an actual
+              # plugin environment.
+              pluginDerivations = builtins.attrValues (
+                removeAttrs plugins [
+                  "buildPlugin"
+                  "octolapse"
+                  "octoprint-dashboard"
+                ]
+              );
+            in
+            {
+              inherit (self) python;
+              updateScript = nix-update-script { };
+              tests = {
+                inherit plugins;
+                inherit (nixosTests) octoprint;
+                # Builds every packaged plugin alongside OctoPrint itself and
+                # asserts that OctoPrint's own plugin loader can actually
+                # import all of them without error. This catches plugins
+                # that build fine but are silently dropped at runtime, e.g.
+                # a missing runtime dependency or a use of a module removed
+                # from a newer Python's standard library.
+                pluginsLoad =
+                  pkgs.runCommand "octoprint-plugins-load-test"
+                    {
+                      nativeBuildInputs = [
+                        (self.python.withPackages (ps: [ ps.octoprint ] ++ pluginDerivations))
+                      ];
+                    }
+                    ''
+                      python3 ${./test-plugins-load.py}
+                      touch $out
+                    '';
+              };
             };
-          };
 
           meta = {
             homepage = "https://octoprint.org/";
diff --git a/pkgs/by-name/oc/octoprint/test-plugins-load.py b/pkgs/by-name/oc/octoprint/test-plugins-load.py
new file mode 100644
index 000000000000..2900b001add8
--- /dev/null
+++ b/pkgs/by-name/oc/octoprint/test-plugins-load.py
@@ -0,0 +1,32 @@
+import logging
+import sys
+
+errors = []
+
+
+class ErrorCollector(logging.Handler):
+    def emit(self, record):
+        if record.levelno >= logging.ERROR:
+            errors.append(self.format(record))
+
+
+logging.getLogger().addHandler(ErrorCollector())
+logging.getLogger().setLevel(logging.ERROR)
+
+from octoprint.plugin.core import PluginManager
+
+manager = PluginManager(
+    plugin_folders=[],
+    plugin_bases=[object],
+    plugin_entry_points="octoprint.plugin",
+    logging_prefix="test.",
+)
+manager.reload_plugins()
+
+if errors:
+    print("One or more plugins failed to load:", file=sys.stderr)
+    for error in errors:
+        print(f"  {error}", file=sys.stderr)
+    sys.exit(1)
+
+print(f"{len(manager.plugins)} plugins loaded successfully: {sorted(manager.plugins)}")
