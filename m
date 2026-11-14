From: =?utf-8?q?Gr=C3=A9gor_QU=C3=89TEL?= <48437427+gquetel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.{mlflow,mlflow-skinny,mlflow-tracing}: 3.17.1 -> 3.18.0
Date: Sat, 14 Nov 2026 15:38:31 +0000
Message-ID: <588239.patch.3874ed902450@nixpkgs.nixlore.dev>
In-Reply-To: <588239@nixpkgs.nixlore.dev>
References: <588239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588239/commits/3874ed902450de2ddc5b9a8296c198a59dc81f00
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mlflow/mlflow/releases/tag/v3.18.0
---
 .../development/python-modules/mlflow-skinny/default.nix | 4 +++-
 .../python-modules/mlflow-tracing/default.nix            | 2 +-
 pkgs/development/python-modules/mlflow/default.nix       | 4 ++--
 .../python-modules/mlflow/subprocess-pythonpath.patch    | 9 +++++----
 pkgs/development/python-modules/mmcv/default.nix         | 7 +++++++
 5 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/mlflow-skinny/default.nix b/pkgs/development/python-modules/mlflow-skinny/default.nix
index f33ce72de0cd..04a2b6699b76 100644
--- a/pkgs/development/python-modules/mlflow-skinny/default.nix
+++ b/pkgs/development/python-modules/mlflow-skinny/default.nix
@@ -23,6 +23,7 @@
   protobuf,
   pydantic,
   python-dotenv,
+  python-multipart,
   pyyaml,
   requests,
   sqlparse,
@@ -40,7 +41,7 @@ buildPythonPackage (finalAttrs: {
     owner = "mlflow";
     repo = "mlflow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-myWmiBc6TuoVuS10TLqWZoCmPJdzynDJS7ImwkHP5Lk=";
+    hash = "sha256-GSgyzG8V84Z103WjBqQV3hTxhkdkMpZLJ5yL2yDyvsc=";
   };
 
   postPatch = ''
@@ -70,6 +71,7 @@ buildPythonPackage (finalAttrs: {
     protobuf
     pydantic
     python-dotenv
+    python-multipart
     pyyaml
     requests
     sqlparse
diff --git a/pkgs/development/python-modules/mlflow-tracing/default.nix b/pkgs/development/python-modules/mlflow-tracing/default.nix
index 44cedd541379..c363a9f35376 100644
--- a/pkgs/development/python-modules/mlflow-tracing/default.nix
+++ b/pkgs/development/python-modules/mlflow-tracing/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
     owner = "mlflow";
     repo = "mlflow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-myWmiBc6TuoVuS10TLqWZoCmPJdzynDJS7ImwkHP5Lk=";
+    hash = "sha256-GSgyzG8V84Z103WjBqQV3hTxhkdkMpZLJ5yL2yDyvsc=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index 5cf0e9542270..c125e6da3751 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mlflow";
-  version = "3.17.1";
+  version = "3.18.0";
   format = "wheel";
 
   # We build from the PyPI wheel rather than fetchFromGitHub, because the mlflow-server
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
     format = "wheel";
     dist = "py3";
     python = "py3";
-    hash = "sha256-cmv3/qwl29tbMJi/ILhldDk7t1Ro7vchkC7AJeckdS8=";
+    hash = "sha256-vn2Eug0LEjkvW1MmDNs+bXt+9LgMKdqQqJtaH223EC8=";
   };
 
   # Nix-wrapped python populates sys.path via NIX_PYTHONPATH/site hooks,
diff --git a/pkgs/development/python-modules/mlflow/subprocess-pythonpath.patch b/pkgs/development/python-modules/mlflow/subprocess-pythonpath.patch
index 5d13a57dffa0..2af8ab7702ba 100644
--- a/pkgs/development/python-modules/mlflow/subprocess-pythonpath.patch
+++ b/pkgs/development/python-modules/mlflow/subprocess-pythonpath.patch
@@ -1,14 +1,15 @@
 --- a/mlflow/server/__init__.py
 +++ b/mlflow/server/__init__.py
-@@ -474,6 +474,11 @@
-             else tempfile.mkdtemp()
-         )
+@@ -657,6 +657,12 @@
+         "true" if using_uvicorn and _uvicorn_opts_enable_tls(uvicorn_opts) else "false"
+     )
+ 
 +    # In Nix-packaged environments sys.path is populated by wrappers but
 +    # PYTHONPATH is never set in os.environ, so subprocesses (uvicorn,
 +    # gunicorn) cannot find packages. Propagate it when not already set.
 +    if "PYTHONPATH" not in os.environ:
 +        env_map.setdefault("PYTHONPATH", os.pathsep.join(p for p in sys.path if p))
-
++
      server_proc = _exec_cmd(
          full_command,
          extra_env=env_map,
diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
index badbe4878b64..d0184851694b 100644
--- a/pkgs/development/python-modules/mmcv/default.nix
+++ b/pkgs/development/python-modules/mmcv/default.nix
@@ -61,6 +61,13 @@ buildPythonPackage (finalAttrs: {
       substituteInPlace setup.py \
         --replace-fail "cpu_use = 4" "cpu_use = $NIX_BUILD_CORES" \
         --replace-fail "return locals()['__version__']" "return '${finalAttrs.version}'"
+    ''
+    # torch >= 2.15 requires C++20
+    + ''
+      substituteInPlace setup.py \
+        --replace-fail \
+          "-std=c++17" \
+          "-std=c++20"
     '';
 
   nativeBuildInputs = [
