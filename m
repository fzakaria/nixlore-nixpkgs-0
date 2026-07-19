From: "Aldo Borrero" <82811+aldoborrero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildPython hooks: keep bytecode out of dist-info directories
Date: Sun, 19 Jul 2026 12:42:54 +0000
Message-ID: <543502.patch.a73dca080bb5@nixpkgs.nixlore.dev>
In-Reply-To: <543502@nixpkgs.nixlore.dev>
References: <543502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543502/commits/a73dca080bb5fdd57566a2a28b26cfb57179657d
X-GitHub-Login: aldoborrero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some wheels ship Python files inside their distribution metadata;
av, for example, carries licenses/AUTHORS.py in its dist-info. All
three bytecode-producing install paths compile such files into
__pycache__ directories inside the package metadata, and the
resulting .pyc embeds the package's own absolute store path:

* pypaInstallPhase: python -m installer bytecompiles every .py it
  installs, dist-info contents included. The generated .pyc is not
  listed in RECORD.

* pipInstallPhase: pip does the same for the wheels it installs.

* pythonRecompileBytecodePhase (packages using the hook from #81441):
  the compileall sweep over site-packages has the same effect.

Compile artifacts do not belong in metadata directories; downstream
tooling that copies dist-info directories or scans them for store
path references trips over the self-referencing .pyc.

Remove metadata __pycache__ after the wheel installers run, and prune
*.dist-info/*.egg-info from the recompile hook's compileall sweep
(its preceding bytecode wipe already removes stale artifacts).
---
 .../interpreters/python/hooks/pip-install-hook.sh         | 8 ++++++++
 .../interpreters/python/hooks/pypa-install-hook.sh        | 8 ++++++++
 .../python/hooks/python-recompile-bytecode-hook.sh        | 4 +++-
 3 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/pip-install-hook.sh b/pkgs/development/interpreters/python/hooks/pip-install-hook.sh
index 0f718a6c4bb8..d909616cbbba 100644
--- a/pkgs/development/interpreters/python/hooks/pip-install-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pip-install-hook.sh
@@ -24,6 +24,14 @@ pipInstallPhase() {
     @pythonInterpreter@ -m pip install ./*.whl "${flagsArray[@]}"
     popd || return 1
 
+    # Some wheels ship .py files inside their dist-info (e.g. av carries
+    # licenses/AUTHORS.py); pip byte-compiles those too, embedding the
+    # package's own store path in bytecode inside its metadata.
+    for metadata in "$out"/@pythonSitePackages@/*.dist-info; do
+        [ -d "$metadata" ] || continue
+        find "$metadata" -name '__pycache__' -type d -prune -exec rm -rf {} +
+    done
+
     runHook postInstall
     echo "Finished executing pipInstallPhase"
 }
diff --git a/pkgs/development/interpreters/python/hooks/pypa-install-hook.sh b/pkgs/development/interpreters/python/hooks/pypa-install-hook.sh
index 54e6375bb861..812347728224 100644
--- a/pkgs/development/interpreters/python/hooks/pypa-install-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pypa-install-hook.sh
@@ -14,6 +14,14 @@ pypaInstallPhase() {
 
     popd >/dev/null
 
+    # Some wheels ship .py files inside their dist-info (e.g. av carries
+    # licenses/AUTHORS.py); installer byte-compiles those too, embedding
+    # the package's own store path in bytecode inside its metadata.
+    for metadata in "$out"/@pythonSitePackages@/*.dist-info; do
+        [ -d "$metadata" ] || continue
+        find "$metadata" -name '__pycache__' -type d -prune -exec rm -rf {} +
+    done
+
     export PYTHONPATH="$out/@pythonSitePackages@:$PYTHONPATH"
 
     runHook postInstall
diff --git a/pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh b/pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh
index b64a44b650b3..9343f77f3d90 100644
--- a/pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh
@@ -16,7 +16,9 @@ pythonRecompileBytecodePhase() {
         done
     fi
 
-    find "$out"/@pythonSitePackages@ -name "*.py" -exec @pythonInterpreter@ -OO -m compileall @compileArgs@ {} +
+    # Skip metadata directories: some packages ship .py files inside their
+    # dist-info, and compiling those embeds the store path in the metadata.
+    find "$out"/@pythonSitePackages@ \( -name '*.dist-info' -o -name '*.egg-info' \) -prune -o -name '*.py' -exec @pythonInterpreter@ -OO -m compileall @compileArgs@ {} +
 }
 
 if [ -z "${dontUsePythonRecompileBytecode-}" ]; then
