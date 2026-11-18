From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: pass -P to more standalone Python scripts in the store
Date: Wed, 18 Nov 2026 03:38:32 +0000
Message-ID: <589739.patch.c4d3d6002053@nixpkgs.nixlore.dev>
In-Reply-To: <589739@nixpkgs.nixlore.dev>
References: <589739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589739/commits/c4d3d600205312991b851297a881b8502e177445
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.2-sol)
---
 nixos/lib/test-driver/nixos-test-driver-docstrings.nix     | 2 +-
 nixos/modules/services/networking/sabnzbd/default.nix      | 2 +-
 pkgs/by-name/an/angr-management/package.nix                | 2 +-
 pkgs/by-name/di/discord/darwin.nix                         | 2 +-
 pkgs/by-name/el/elasticmq-server-bin/elasticmq-test.nix    | 4 ++--
 pkgs/by-name/el/elliptic_curves/package.nix                | 2 +-
 pkgs/by-name/ni/nix-required-mounts/closure.nix            | 2 +-
 pkgs/by-name/te/tere/package.nix                           | 2 +-
 pkgs/by-name/xl/xla/tests/cuda-configure-check-test.py     | 2 +-
 pkgs/development/cuda-modules/packages/cuda_nvcc/tests.nix | 2 +-
 pkgs/development/python-modules/angr/default.nix           | 2 +-
 pkgs/development/python-modules/emerge/tests/default.nix   | 2 +-
 pkgs/development/python-modules/py3dtiles/default.nix      | 2 +-
 pkgs/servers/dict/dictd-wordnet.nix                        | 2 +-
 14 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/nixos/lib/test-driver/nixos-test-driver-docstrings.nix b/nixos/lib/test-driver/nixos-test-driver-docstrings.nix
index 107d590e2745..6884312df6e5 100644
--- a/nixos/lib/test-driver/nixos-test-driver-docstrings.nix
+++ b/nixos/lib/test-driver/nixos-test-driver-docstrings.nix
@@ -11,6 +11,6 @@ in
 
 runCommand "nixos-test-driver-docstrings" env ''
   mkdir $out
-  python3 ${./src/extract-docstrings.py} ${./src/test_driver/machine/__init__.py} \
+  python3 -P ${./src/extract-docstrings.py} ${./src/test_driver/machine/__init__.py} \
     > $out/machine-methods.md
 ''
diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
index 3775ba680758..62e983188551 100644
--- a/nixos/modules/services/networking/sabnzbd/default.nix
+++ b/nixos/modules/services/networking/sabnzbd/default.nix
@@ -518,7 +518,7 @@ in
 
           tmpfile=$(mktemp)
 
-          ${lib.getExe (pkgs.python3.withPackages (py: [ py.configobj ]))} \
+          ${lib.getExe (pkgs.python3.withPackages (py: [ py.configobj ]))} -P \
             ${./config_merge.py} \
             "''${files[@]}" \
             > "$tmpfile"
diff --git a/pkgs/by-name/an/angr-management/package.nix b/pkgs/by-name/an/angr-management/package.nix
index 23fb40300be9..82dbf2903105 100644
--- a/pkgs/by-name/an/angr-management/package.nix
+++ b/pkgs/by-name/an/angr-management/package.nix
@@ -85,7 +85,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
         export PYTHONPATH=${finalAttrs.finalPackage}/${python3.sitePackages}
         export QT_API=pyside6
         export QT_QPA_PLATFORM=offscreen
-        python ${./tests/smoke.py} ${finalAttrs.version}
+        python -P ${./tests/smoke.py} ${finalAttrs.version}
 
         set +e
         timeout 5s ${finalAttrs.finalPackage}/bin/angr-management >launcher.log 2>&1
diff --git a/pkgs/by-name/di/discord/darwin.nix b/pkgs/by-name/di/discord/darwin.nix
index 4bc2563984b0..829351f3e953 100644
--- a/pkgs/by-name/di/discord/darwin.nix
+++ b/pkgs/by-name/di/discord/darwin.nix
@@ -42,7 +42,7 @@ let
   src = fetchurl { inherit (source.distro) url hash; };
 
   fixDistroSymlinks = writeScript "discord-fix-distro-symlinks.py" ''
-    #!${python3.interpreter}
+    #!${python3.interpreter} -P
     import pathlib
     import sys
     import tarfile
diff --git a/pkgs/by-name/el/elasticmq-server-bin/elasticmq-test.nix b/pkgs/by-name/el/elasticmq-server-bin/elasticmq-test.nix
index bd7f43c86893..0ab59f7d0d0b 100644
--- a/pkgs/by-name/el/elasticmq-server-bin/elasticmq-test.nix
+++ b/pkgs/by-name/el/elasticmq-server-bin/elasticmq-test.nix
@@ -51,8 +51,8 @@ runCommand "${elasticmq-server.name}-tests"
     SERVER_PID=$!
     sleep 10
 
-    python $putMessagePy
-    python $checkMessagePy
+    python -P $putMessagePy
+    python -P $checkMessagePy
     touch $out
 
     # needed on darwin
diff --git a/pkgs/by-name/el/elliptic_curves/package.nix b/pkgs/by-name/el/elliptic_curves/package.nix
index 810f8ec3f84f..3980a21485ec 100644
--- a/pkgs/by-name/el/elliptic_curves/package.nix
+++ b/pkgs/by-name/el/elliptic_curves/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     export SAGE_SHARE="$out/share"
     export PYTHONPATH=$PWD
 
-    ${python3.interpreter} ${spkg-install}
+    ${python3.interpreter} -P ${spkg-install}
   '';
 
   meta = {
diff --git a/pkgs/by-name/ni/nix-required-mounts/closure.nix b/pkgs/by-name/ni/nix-required-mounts/closure.nix
index d4aadececf6d..b53802d244d8 100644
--- a/pkgs/by-name/ni/nix-required-mounts/closure.nix
+++ b/pkgs/by-name/ni/nix-required-mounts/closure.nix
@@ -35,5 +35,5 @@ runCommand "allowed-patterns.json"
     };
   }
   ''
-    python ${./scripts/nix_required_mounts_closure.py}
+    python -P ${./scripts/nix_required_mounts_closure.py}
   ''
diff --git a/pkgs/by-name/te/tere/package.nix b/pkgs/by-name/te/tere/package.nix
index 12af1703c19c..1466d3345ce4 100644
--- a/pkgs/by-name/te/tere/package.nix
+++ b/pkgs/by-name/te/tere/package.nix
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage {
           exit(1)
       '';
     in
-    "${python-with-toml}/bin/python3 ${script}";
+    "${python-with-toml}/bin/python3 -P ${script}";
 
   meta = {
     description = "Faster alternative to cd + ls";
diff --git a/pkgs/by-name/xl/xla/tests/cuda-configure-check-test.py b/pkgs/by-name/xl/xla/tests/cuda-configure-check-test.py
index 310ee12bc9f2..dfee77732c78 100644
--- a/pkgs/by-name/xl/xla/tests/cuda-configure-check-test.py
+++ b/pkgs/by-name/xl/xla/tests/cuda-configure-check-test.py
@@ -33,7 +33,7 @@ class CudaConfigureCheckTest(unittest.TestCase):
                 )
             )
             result = subprocess.run(
-                [sys.executable, str(CHECKER), str(root), str(expected)],
+                [sys.executable, "-P", str(CHECKER), str(root), str(expected)],
                 capture_output=True,
                 text=True,
                 check=False,
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/tests.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests.nix
index 3af567253c96..ed79098df831 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvcc/tests.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/tests.nix
@@ -274,7 +274,7 @@ in
       export FAKE_LOG=$PWD/log
 
       status() { "$@" && echo 0 || echo $?; }
-      signal() { python3 ${./tests/signal.py} "$@"; }
+      signal() { python3 -P ${./tests/signal.py} "$@"; }
       expect() {
         if [[ $1 != "$2" ]]; then
           nixErrorLog "$3: expected $2, got $1"
diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
index 8b472673bd57..4ad1524f68b7 100644
--- a/pkgs/development/python-modules/angr/default.nix
+++ b/pkgs/development/python-modules/angr/default.nix
@@ -173,7 +173,7 @@ buildPythonPackage (finalAttrs: {
       }
       ''
         cc -O1 ${./tests/fixture.c} -o fixture
-        python ${./tests/smoke.py} "$PWD/fixture" ${finalAttrs.version}
+        python -P ${./tests/smoke.py} "$PWD/fixture" ${finalAttrs.version}
         touch "$out"
       '';
 
diff --git a/pkgs/development/python-modules/emerge/tests/default.nix b/pkgs/development/python-modules/emerge/tests/default.nix
index 3766debd4791..a423542cc708 100644
--- a/pkgs/development/python-modules/emerge/tests/default.nix
+++ b/pkgs/development/python-modules/emerge/tests/default.nix
@@ -63,7 +63,7 @@ let
         }
       )
       ''
-        ${lib.optionalString (!stdenv.hostPlatform.isDarwin) "xvfb-run "}python ${file}
+        ${lib.optionalString (!stdenv.hostPlatform.isDarwin) "xvfb-run "}python -P ${file}
         mkdir -p $out
         cp *.png $out
       '';
diff --git a/pkgs/development/python-modules/py3dtiles/default.nix b/pkgs/development/python-modules/py3dtiles/default.nix
index c5b0ea3de5ac..bd44d9f1167c 100644
--- a/pkgs/development/python-modules/py3dtiles/default.nix
+++ b/pkgs/development/python-modules/py3dtiles/default.nix
@@ -114,7 +114,7 @@ buildPythonPackage (finalAttrs: {
       chronic py3dtiles convert --out test1 ./tests/fixtures/simple.xyz
       chronic py3dtiles convert --out test2 ./tests/fixtures/with_srs_3857.las
       chronic py3dtiles convert tests/fixtures/simple.ply
-      chronic python ${testScript}
+      chronic python -P ${testScript}
       runHook pytestCheckPhase
       runHook postInstallCheck
     '';
diff --git a/pkgs/servers/dict/dictd-wordnet.nix b/pkgs/servers/dict/dictd-wordnet.nix
index 244dac45f06c..4bdcc89438ca 100644
--- a/pkgs/servers/dict/dictd-wordnet.nix
+++ b/pkgs/servers/dict/dictd-wordnet.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     done
 
     source_date=$(date --utc --date=@$SOURCE_DATE_EPOCH "+%F %T")
-    faketime -f "$source_date" python ${convert} $DATA
+    faketime -f "$source_date" python -P ${convert} $DATA
     echo en_US.UTF-8 > locale
   '';
 
