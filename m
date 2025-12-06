From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.debugpy: remove hardcode-version patch
Date: Sat, 06 Dec 2025 05:08:34 +0000
Message-ID: <468328.patch.a2457971717b@nixpkgs.nixlore.dev>
In-Reply-To: <468328@nixpkgs.nixlore.dev>
References: <468328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468328/commits/a2457971717b9db2aa7a9ea7063d3a3e670636d1
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/debugpy/default.nix        |  5 --
 .../debugpy/hardcode-version.patch            | 47 -------------------
 2 files changed, 52 deletions(-)
 delete mode 100644 pkgs/development/python-modules/debugpy/hardcode-version.patch

diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
index ed81790c081e..bf1aa352522d 100644
--- a/pkgs/development/python-modules/debugpy/default.nix
+++ b/pkgs/development/python-modules/debugpy/default.nix
@@ -46,11 +46,6 @@ buildPythonPackage rec {
   };
 
   patches = [
-    # Use nixpkgs version instead of versioneer
-    (replaceVars ./hardcode-version.patch {
-      inherit version;
-    })
-
     # Fix importing debugpy in:
     # - test_nodebug[module-launch(externalTerminal)]
     # - test_nodebug[module-launch(integratedTerminal)]
diff --git a/pkgs/development/python-modules/debugpy/hardcode-version.patch b/pkgs/development/python-modules/debugpy/hardcode-version.patch
deleted file mode 100644
index 00e77bd75b94..000000000000
--- a/pkgs/development/python-modules/debugpy/hardcode-version.patch
+++ /dev/null
@@ -1,47 +0,0 @@
-diff --git a/setup.py b/setup.py
-index d16a27c5..a7e407e1 100644
---- a/setup.py
-+++ b/setup.py
-@@ -12,7 +12,6 @@ import sys
- 
- 
- sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
--import versioneer  # noqa
- 
- del sys.path[0]
- 
-@@ -145,13 +144,13 @@ if __name__ == "__main__":
-     if platforms is not None:
-         extras["platforms"] = platforms
- 
--    cmds = versioneer.get_cmdclass()
-+    cmds = {}
-     override_build(cmds)
-     override_build_py(cmds)
- 
-     setuptools.setup(
-         name="debugpy",
--        version=versioneer.get_version(),
-+        version="@version@",
-         description="An implementation of the Debug Adapter Protocol for Python",  # noqa
-         long_description=long_description,
-         long_description_content_type="text/markdown",
-diff --git a/src/debugpy/public_api.py b/src/debugpy/public_api.py
-index c61a2607..f26f8272 100644
---- a/src/debugpy/public_api.py
-+++ b/src/debugpy/public_api.py
-@@ -7,8 +7,6 @@ from __future__ import annotations
- import functools
- import typing
- 
--from debugpy import _version
--
- 
- # Expose debugpy.server API from subpackage, but do not actually import it unless
- # and until a member is invoked - we don't want the server package loaded in the
-@@ -192,4 +190,4 @@ def trace_this_thread(__should_trace: bool):
-     """
- 
- 
--__version__: str = _version.get_versions()["version"]
-+__version__: str = "@version@"
