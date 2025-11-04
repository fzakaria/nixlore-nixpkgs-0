From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python{2,3}Packages.pythonImportChecksHook: use a "clean" $PYTHONPATH
Date: Tue, 04 Nov 2025 18:56:29 +0000
Message-ID: <458558.patch.cb18fc610ee1@nixpkgs.nixlore.dev>
In-Reply-To: <458558@nixpkgs.nixlore.dev>
References: <458558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458558/commits/cb18fc610ee1d3e2f56d549196fa8e9dd22e0c0b
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, non-propagated build inputs can leak into the import check's
environment, leading to packages not having all the dependencies they need
specified (with a false sense of security due to the import check succeeding).

To fix this, we construct a clean $PYTHONPATH consisting of only
propagatedBuildInputs (and, for rare cases like pytest plugins where you
might not want to propagate pytest itself, buildInputs).

Fixes https://github.com/NixOS/nixpkgs/issues/457347.
---
 .../interpreters/python/hooks/python-imports-check-hook.sh    | 3 +--
 pkgs/development/interpreters/python/mk-python-derivation.nix | 4 ++++
 .../interpreters/python/python2/mk-python-derivation.nix      | 4 ++++
 3 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh b/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh
index c3c758d6a902..0bb4409e6595 100644
--- a/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh
@@ -14,11 +14,10 @@ pythonImportsCheckPhase() {
             echo "Using python specific output \$python for imports check"
             pythonImportsCheckOutput=$python
         fi
-        export PYTHONPATH="$pythonImportsCheckOutput/@pythonSitePackages@:$PYTHONPATH"
         # Python modules and namespaces names are Python identifiers, which must not contain spaces.
         # See https://docs.python.org/3/reference/lexical_analysis.html
         # shellcheck disable=SC2048,SC2086
-        (cd "$pythonImportsCheckOutput" && @pythonCheckInterpreter@ -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]})
+        (export PYTHONPATH="$pythonImportsCheckOutput/@pythonSitePackages@:$cleanPythonPath" && cd "$pythonImportsCheckOutput" && @pythonCheckInterpreter@ -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]})
     fi
 }
 
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 04deb32b6a3a..d715f34b7e23 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -396,6 +396,10 @@ let
 
       inherit dontWrapPythonPrograms;
 
+      preInstall = lib.optionalString (stdenv.buildPlatform == stdenv.hostPlatform) ''
+        export cleanPythonPath=${lib.escapeShellArg (lib.concatMapStringsSep ":" (p: "${p}/${python.sitePackages}") (python.pkgs.requiredPythonModules (finalAttrs.propagatedBuildInputs ++ finalAttrs.buildInputs)))}
+      '';
+
       postFixup =
         optionalString (!finalAttrs.dontWrapPythonPrograms) ''
           wrapPythonPrograms
diff --git a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
index 4bdda1506290..9ab8551dcb71 100644
--- a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
@@ -256,6 +256,10 @@ let
         nativeInstallCheckInputs = nativeCheckInputs;
         installCheckInputs = checkInputs;
 
+        preInstall = lib.optionalString (stdenv.buildPlatform == stdenv.hostPlatform) ''
+          export cleanPythonPath=${lib.escapeShellArg (lib.concatMapStringsSep ":" (p: "${p}/${python.sitePackages}") (python.pkgs.requiredPythonModules (self.propagatedBuildInputs ++ self.buildInputs)))}
+        '';
+
         postFixup =
           lib.optionalString (!dontWrapPythonPrograms) ''
             wrapPythonPrograms
