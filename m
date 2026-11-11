From: "4parat" <hautot.guillaume@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/65] python3Packages.passagemath-conf: init at 10.8.13.0
Date: Wed, 11 Nov 2026 18:51:42 +0000
Message-ID: <586858.patch.bb8246752116@nixpkgs.nixlore.dev>
In-Reply-To: <586858@nixpkgs.nixlore.dev>
References: <586858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586858/commits/bb8246752116086e66af73bd89526416c5544d9b
X-GitHub-Login: 4parat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the Nix specific implementation of passagemath-conf.
---
 .../passagemath-conf-nix/default.nix          |  26 +++
 .../passagemath-conf-nix/sage-conf/README.rst | 152 ++++++++++++++++++
 .../sage-conf/_sage_conf/__main__.py          |  24 +++
 .../sage-conf/_sage_conf/_conf.py             |  32 ++++
 .../sage-conf/pyproject.toml                  |  15 ++
 .../sage-conf/sage/config.py                  |   6 +
 .../passagemath-conf-nix/sage-conf/setup.py   |  13 ++
 7 files changed, 268 insertions(+)
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-conf-nix/default.nix
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/README.rst
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/_sage_conf/__main__.py
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/_sage_conf/_conf.py
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/pyproject.toml
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/sage/config.py
 create mode 100644 pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/setup.py

diff --git a/pkgs/development/python-modules/passagemath/passagemath-conf-nix/default.nix b/pkgs/development/python-modules/passagemath/passagemath-conf-nix/default.nix
new file mode 100644
index 000000000000..cea55b62ebf2
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-conf-nix/default.nix
@@ -0,0 +1,26 @@
+{
+  buildPythonPackage,
+  lib,
+  setuptools,
+  ...
+}:
+let
+  pname = "passagemath-conf";
+  version = "10.8.13.0";
+in
+buildPythonPackage {
+  inherit pname version;
+
+  pyproject = true;
+  src = ./sage-conf;
+  build-system = [
+    setuptools
+  ];
+
+  meta = {
+    description = "Nix specific's `passagemath-conf` implementation";
+    homepage = "https://passagemath.org";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/README.rst b/pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/README.rst
new file mode 100644
index 000000000000..39793775fa3d
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/README.rst
@@ -0,0 +1,152 @@
+passagemath: Configuration module for the Sage library
+==========================================================
+
+`passagemath <https://github.com/passagemath/passagemath>`__ is open
+source mathematical software in Python, released under the GNU General
+Public Licence GPLv2+.
+
+It is a fork of `SageMath <https://www.sagemath.org/>`__, which has been
+developed 2005-2025 under the motto “Creating a Viable Open Source
+Alternative to Magma, Maple, Mathematica, and MATLAB”.
+
+The passagemath fork was created in October 2024 with the following
+goals:
+
+-  providing modularized installation with pip, thus completing a `major
+   project started in 2020 in the Sage
+   codebase <https://github.com/sagemath/sage/issues/29705>`__,
+-  establishing first-class membership in the scientific Python
+   ecosystem,
+-  giving `clear attribution of upstream
+   projects <https://groups.google.com/g/sage-devel/c/6HO1HEtL1Fs/m/G002rPGpAAAJ>`__,
+-  providing independently usable Python interfaces to upstream
+   libraries,
+-  providing `platform portability and integration testing
+   services <https://github.com/passagemath/passagemath/issues/704>`__
+   to upstream projects,
+-  inviting collaborations with upstream projects,
+-  `building a professional, respectful, inclusive
+   community <https://groups.google.com/g/sage-devel/c/xBzaINHWwUQ>`__,
+-  developing a port to `Pyodide <https://pyodide.org/en/stable/>`__ for
+   serverless deployment with Javascript,
+-  developing a native Windows port.
+
+`Full documentation <https://passagemath.org/docs/latest/html/en/index.html>`__ is
+available online.
+
+passagemath attempts to support all major Linux distributions and recent versions of
+macOS. Use on Windows currently requires the use of Windows Subsystem for Linux or
+virtualization.
+
+Complete sets of binary wheels are provided on PyPI for Python versions 3.10.x-3.14.x.
+
+
+About this pip-installable distribution package
+-----------------------------------------------
+
+This distribution package ``passagemath-conf`` provides:
+
+- a single Python module, ``sage.config``, providing configuration information
+  to the Sage library at the time of its installation and at its runtime
+
+- a console script ``sage-config``, for querying the variables of ``sage.config``
+  from the shell
+
+- a sourcable shell script ``sage-env-config``, providing additional configuration
+  information in the form of environment variables
+
+The modularized distribution packages of the Sage library
+may declare ``passagemath-conf`` both as a PEP 518 build-system requirement and a run-time
+dependency ("install-requires").
+
+The ``passagemath-conf`` distribution package is polymorphic:  It has several implementations.
+
+
+passagemath-conf sdist on PyPI
+------------------------------
+
+This implementation of the package comes from the directory
+`pkgs/sage-conf_pypi <https://github.com/passagemath/passagemath/tree/main/pkgs/sage-conf_pypi/>`_.
+
+To install, use ``pip install -v passagemath-conf``.  Using ``-v`` ensures that diagnostic
+messages are displayed.
+
+On installation (or building a wheel), it invokes ``sage_bootstrap`` to establish
+a build tree (``SAGE_ROOT``) and installation tree (``SAGE_LOCAL``) for
+the SageMath distribution.  By default, it uses a subdirectory of ``$HOME/.sage``
+that is specific to the version of the distribution and the version of Python in
+use.  If several virtual environments over the same version of Python install
+``passagemath-conf``, they will share these trees.
+
+After installation of ``passagemath-conf``, a wheelhouse containing wheels of
+various libraries is available; type ``ls $(sage-config
+SAGE_SPKG_WHEELS)`` to list them and ``pip install $(sage-config
+SAGE_SPKG_WHEELS)/*.whl`` to install them.  After this, you can install the Sage
+library, for example, using ``pip install sagemath-standard``.
+
+Customization with environment variables:
+
+- ``SAGE_CONF_FILE``, ``SAGE_CONF_ENV_FILE``
+
+  To skip creation of a build tree and bring your own configuration instead,
+  use the environment variables ``SAGE_CONF_FILE`` or ``SAGE_CONF_ENV_FILE``
+  at the build time of the package. The files named by these variables
+  are copied as ``_sage_conf.py`` and ``sage-env-config``.
+
+  For example, to skip creation of a build tree and set no configuration
+  variables at all, you can use::
+
+    export SAGE_CONF_FILE=/dev/null
+
+- ``SAGE_CONF_CONFIGURE_ARGS``
+
+  If set, this is appended to the invocation of ``./configure``.
+
+- ``SAGE_CONF_TARGETS``
+
+  The Makefile targets to build. The default is ``build`` (which builds all
+  standard non-Python and Python packages that have not been disabled).
+  To disable building the wheelhouse, you can use::
+
+    export SAGE_CONF_TARGETS=build-local
+
+
+passagemath-conf in the traditional installation as Sage-the-distribution
+-------------------------------------------------------------------------
+
+The original version of the distribution package ``passagemath-conf`` is used
+internally in Sage-the-distribution.  It is provided in the directory
+`pkgs/sage-conf <https://github.com/passagemath/passagemath/tree/main/pkgs/sage-conf/>`_.
+This version of the package is generated by the Sage distribution's ``./configure``
+script.
+
+
+passagemath-conf for conda
+--------------------------
+
+The version of the distribution package in the directory
+`pkgs/sage-conf_conda <https://github.com/passagemath/passagemath/tree/main/pkgs/sage-conf_conda/>`_
+may be used in an installation method of SageMath, where all packages
+are provided by conda.  This method is described in
+https://passagemath.org/docs/latest/html/en/installation/conda.html#using-conda-to-provide-all-dependencies-for-the-sage-library-experimental
+
+
+passagemath-conf in downstream distributions
+--------------------------------------------
+
+If the customization through the environment variables ``SAGE_CONF_...``
+does not give enough flexibility, downstream packagers and advanced developers
+and users can provide their own implementation of the distribution package
+to support the intended deployment of the Sage library.
+
+
+License
+-------
+
+GNU General Public License (GPL) v3 or later
+
+Upstream Contact
+----------------
+
+This package is included in the main repository of passagemath
+in `pkgs/sage-conf* <https://github.com/passagemath/passagemath/tree/main/pkgs/>`_.
diff --git a/pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/_sage_conf/__main__.py b/pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/_sage_conf/__main__.py
new file mode 100644
index 000000000000..7dd9b35fae7b
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/_sage_conf/__main__.py
@@ -0,0 +1,24 @@
+# Entry point 'sage-config'.  It does not depend on any packages.
+
+def _main():
+    from argparse import ArgumentParser
+    from sys import exit, stdout
+
+    import sage.config
+
+    parser = ArgumentParser(prog='sage-config')
+    try:
+        from sage.config import VERSION
+    except ImportError:
+        VERSION = 'none'
+
+    parser.add_argument('--version', help="show version", action="version",
+                       version='%(prog)s ' + VERSION)
+    parser.add_argument("VARIABLE", nargs='?', help="output the value of VARIABLE")
+    args = parser.parse_args()
+    if args.VARIABLE:
+        stdout.write('{}\n'.format(getattr(sage.config, args.VARIABLE)))
+    else:
+        for k in dir(sage.config):
+            if not k.startswith('_'):
+                stdout.write('{}={}\n'.format(k, getattr(sage.config, k)))
diff --git a/pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/_sage_conf/_conf.py b/pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/_sage_conf/_conf.py
new file mode 100644
index 000000000000..26caa972deb2
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/_sage_conf/_conf.py
@@ -0,0 +1,32 @@
+import importlib
+import pkgutil
+
+import _sage_conf
+
+config = {}
+pkg_config_paths = []
+
+for info in sorted(
+    pkgutil.iter_modules(_sage_conf.__path__),
+    key=lambda item: item.name,
+):
+    if not info.name.startswith("passagemath_runtime_"):
+        continue
+
+    module = importlib.import_module(f"_sage_conf.{info.name}")
+
+    for key, value in vars(module).items():
+        if not key.isupper():
+            continue
+
+        # Values of the different PKG_CONFIG_PATHS are merged
+        if key == "PKG_CONFIG_PATHS":
+            pkg_config_paths.extend(value)
+        elif key in config:
+            raise ValueError(f"Duplicate Sage configuration: {key}")
+        else:
+            config[key] = value
+
+config["PKG_CONFIG_PATHS"] = list(dict.fromkeys(pkg_config_paths))
+
+globals().update(config)
diff --git a/pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/pyproject.toml b/pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/pyproject.toml
new file mode 100644
index 000000000000..9c43f0a95937
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/pyproject.toml
@@ -0,0 +1,15 @@
+[build-system]
+requires = ["setuptools"]
+build-backend = "setuptools.build_meta"
+
+[project]
+name = "passagemath-conf"
+version = "10.8.13"
+
+[tool.setuptools]
+py-modules = ["sage.config"]
+packages = ["_sage_conf"]
+
+[project.scripts]
+sage-config = "sage.config:main"
+
diff --git a/pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/sage/config.py b/pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/sage/config.py
new file mode 100644
index 000000000000..a5c554043bab
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/sage/config.py
@@ -0,0 +1,6 @@
+from _sage_conf._conf import *
+from _sage_conf.__main__ import _main
+
+
+if __name__ == "__main__":
+    _main()
diff --git a/pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/setup.py b/pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/setup.py
new file mode 100644
index 000000000000..afa059668164
--- /dev/null
+++ b/pkgs/development/python-modules/passagemath/passagemath-conf-nix/sage-conf/setup.py
@@ -0,0 +1,13 @@
+from setuptools import setup
+from setuptools.dist import Distribution
+
+# setuptools plugins considered harmful:
+# If build isolation is not in use and setuptools_scm is installed,
+# then its file_finders entry point is invoked, which we don't need.
+# And with setuptools_scm 8, we get more trouble:
+# LookupError: pyproject.toml does not contain a tool.setuptools_scm section
+# LookupError: setuptools-scm was unable to detect version ...
+# We just remove all handling of "setuptools.finalize_distribution_options" entry points.
+Distribution._removed = staticmethod(lambda ep: True)
+
+setup()
