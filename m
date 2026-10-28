From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.conda: 26.5.2 -> 26.9.4
Date: Wed, 28 Oct 2026 17:30:44 +0000
Message-ID: <580147.patch.d40d5544ae80@nixpkgs.nixlore.dev>
In-Reply-To: <580147@nixpkgs.nixlore.dev>
References: <580147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580147/commits/d40d5544ae808b35325e7d6507529fbeedd6e1dc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/conda/conda/compare/26.5.2...26.9.4
---
 .../python-modules/conda/0001-conda_exe.patch | 59 +++++++++++--------
 .../python-modules/conda/default.nix          |  9 ++-
 2 files changed, 40 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/python-modules/conda/0001-conda_exe.patch b/pkgs/development/python-modules/conda/0001-conda_exe.patch
index 9746ae970b42..2c175c1febb3 100644
--- a/pkgs/development/python-modules/conda/0001-conda_exe.patch
+++ b/pkgs/development/python-modules/conda/0001-conda_exe.patch
@@ -1,8 +1,8 @@
-diff --git i/conda/base/context.py w/conda/base/context.py
-index adf6d6e89..82f2c77f9 100644
---- i/conda/base/context.py
-+++ w/conda/base/context.py
-@@ -832,7 +832,7 @@ class Context(Configuration):
+diff --git a/conda/base/context.py b/conda/base/context.py
+index ebbe9a763..0dab019ec 100644
+--- a/conda/base/context.py
++++ b/conda/base/context.py
+@@ -901,7 +901,7 @@ class Context(Configuration):
  
      @property
      def conda_prefix(self) -> PathType:
@@ -10,12 +10,19 @@ index adf6d6e89..82f2c77f9 100644
 +        return expand("~/.conda")
  
      @property
-     @deprecated(
-@@ -864,35 +864,20 @@ class Context(Configuration):
+     def av_data_dir(self) -> PathType:
+@@ -923,46 +923,21 @@ class Context(Configuration):
          The vars can refer to each other if necessary since the dict is ordered.
          None means unset it.
          """
--        if context.dev:
+-        if self._dev:
+-            deprecated.topic(
+-                "27.3",
+-                "27.9",
+-                topic="`conda.base.context.Context.dev`",
+-                addendum="Set `PYTHONPATH` to the conda source root instead.",
+-                deprecation_type=FutureWarning,
+-            )
 -            if pythonpath := os.environ.get("PYTHONPATH", ""):
 -                pythonpath = os.pathsep.join((CONDA_SOURCE_ROOT, pythonpath))
 -            else:
@@ -30,22 +37,22 @@ index adf6d6e89..82f2c77f9 100644
 -                "CONDA_PYTHON_EXE": sys.executable,
 -                "_CONDA_ROOT": self.conda_prefix,
 -            }
--        else:
--            exe = os.path.join(
--                self.conda_prefix,
--                BIN_DIRECTORY,
--                "conda.exe" if on_win else "conda",
--            )
--            return {
--                "CONDA_EXE": exe,
--                "_CONDA_EXE": exe,
--                "_CE_M": None,
--                "_CE_CONDA": None,
--                "CONDA_PYTHON_EXE": sys.executable,
--                "_CONDA_ROOT": self.conda_prefix,
--            }
-+        import sys
-+        return {
+-
+-        exe = os.path.join(
+-            self.conda_prefix,
+-            BIN_DIRECTORY,
+-            "conda.exe" if on_win else "conda",
+-        )
+         return {
+-            "CONDA_EXE": exe,
+-            "_CONDA_EXE": exe,
+-            # Shell wrappers expand `"$CONDA_EXE" $_CE_M $_CE_CONDA` (`python -m conda`
+-            # when set). None unsets leftovers; keep the keys while wrappers expand them.
+-            # https://github.com/conda/conda/issues/14142
+-            "_CE_M": None,
+-            "_CE_CONDA": None,
+-            "CONDA_PYTHON_EXE": sys.executable,
+-            "_CONDA_ROOT": self.conda_prefix,
 +            "CONDA_EXE": sys.executable,
 +            "_CONDA_EXE": sys.executable,
 +             # do not confuse with os.path.join, we are joining paths with ; or : delimiters
@@ -57,7 +64,9 @@ index adf6d6e89..82f2c77f9 100644
 +              "_CE_CONDA": "conda",
 +              "CONDA_PYTHON_EXE": sys.executable,
 +              "_CONDA_ROOT": self.conda_prefix,
-+        }
+         }
  
++
      @memoizedproperty
      def channel_alias(self) -> Channel:
+         from ..models.channel import Channel
diff --git a/pkgs/development/python-modules/conda/default.nix b/pkgs/development/python-modules/conda/default.nix
index 8264c4fe5d84..2d52d02e4574 100644
--- a/pkgs/development/python-modules/conda/default.nix
+++ b/pkgs/development/python-modules/conda/default.nix
@@ -28,7 +28,7 @@
 buildPythonPackage rec {
   __structuredAttrs = true;
   pname = "conda";
-  version = "26.5.2";
+  version = "26.9.4";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     owner = "conda";
     repo = "conda";
     tag = version;
-    hash = "sha256-hiH25EcybtyEuks496VgiP4TPwNKI3x1URfwuefJRls=";
+    hash = "sha256-Wc/hAhazJu8xfqp1p+wlpQXkFlybefbfom0Rkc7JV2M=";
   };
 
   build-system = [
@@ -44,7 +44,10 @@ buildPythonPackage rec {
     hatch-vcs
   ];
 
-  pythonRelaxDeps = [ "ruamel-yaml" ];
+  pythonRelaxDeps = [
+    "certifi"
+    "ruamel-yaml"
+  ];
 
   dependencies = [
     archspec
