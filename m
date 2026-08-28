From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.stopit: remove, unused and broken
Date: Fri, 28 Aug 2026 19:47:42 +0000
Message-ID: <557487.patch.cb5135226ed1@nixpkgs.nixlore.dev>
In-Reply-To: <557487@nixpkgs.nixlore.dev>
References: <557487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557487/commits/cb5135226ed1b192f8b64c2bac23a484d4e70b7c
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No package in nixpkgs depends on stopit anymore (snakemake's
dependency on it was dropped in the previous commit since it isn't
actually imported by snakemake's source). It is also currently broken:
its meta.broken evaluates to true because
`lib.versionAtLeast setuptools.version "82"` (setuptools is 83.0.0),
so it wasn't buildable anyway. Add a throw alias pointing users to the
reason for removal, following the convention in python-aliases.nix.

Assisted-by: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../python-modules/stopit/default.nix         | 42 ----------
 .../python-modules/stopit/import_lib.patch    | 81 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 1 insertion(+), 125 deletions(-)
 delete mode 100644 pkgs/development/python-modules/stopit/default.nix
 delete mode 100644 pkgs/development/python-modules/stopit/import_lib.patch

diff --git a/pkgs/development/python-modules/stopit/default.nix b/pkgs/development/python-modules/stopit/default.nix
deleted file mode 100644
index 70ed4c53cc49..000000000000
--- a/pkgs/development/python-modules/stopit/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "stopit";
-  version = "1.1.2";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  # tests are missing from the PyPi tarball
-  src = fetchFromGitHub {
-    owner = "glenfant";
-    repo = "stopit";
-    tag = finalAttrs.version;
-    hash = "sha256-uXJUA70JOGWT2NmS6S7fPrTWAJZ0mZ/hICahIUzjfbw=";
-  };
-
-  build-system = [
-    setuptools # for pkg_resources
-  ];
-
-  patches = [
-    # https://github.com/glenfant/stopit/pull/34
-    ./import_lib.patch
-  ];
-
-  pythonImportsCheck = [ "stopit" ];
-
-  meta = {
-    broken = lib.versionAtLeast setuptools.version "82";
-    description = "Raise asynchronous exceptions in other thread, control the timeout of blocks or callables with a context manager or a decorator";
-    homepage = "https://github.com/glenfant/stopit";
-    changelog = "https://github.com/glenfant/stopit/blob/${finalAttrs.version}/CHANGES.rst";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ veprbl ];
-  };
-})
diff --git a/pkgs/development/python-modules/stopit/import_lib.patch b/pkgs/development/python-modules/stopit/import_lib.patch
deleted file mode 100644
index 240e4b408e68..000000000000
--- a/pkgs/development/python-modules/stopit/import_lib.patch
+++ /dev/null
@@ -1,81 +0,0 @@
-From 9204d1de2ae294b878ed726c8278b28696a91f87 Mon Sep 17 00:00:00 2001
-From: Jonathan Kamens <jik@jik6.kamens.us>
-Date: Wed, 25 Sep 2024 15:52:03 -0400
-Subject: [PATCH 1/2] Use importlib instead of pkg_resources to determine
- package version
-
-`pkg_resources` is deprecated and no longer available for import by
-default as of Python 3.12.
----
- src/stopit/__init__.py | 22 ++++++++++++++--------
- 1 file changed, 14 insertions(+), 8 deletions(-)
-
-diff --git a/src/stopit/__init__.py b/src/stopit/__init__.py
-index 6ca0180..d2fb01e 100644
---- a/src/stopit/__init__.py
-+++ b/src/stopit/__init__.py
-@@ -7,19 +7,25 @@
- Public resources from ``stopit``
- """
- 
--import pkg_resources
-+try:
-+    from importlib.metadata import version
-+    __version__ = version(__name__)
-+except Exception:
-+    # pkg_resources is deprecated as of Python 3.12 and no longer available for
-+    # import by default.
-+    try:
-+        import pkg_resources
-+    except Exception:
-+        LOG.warning(
-+            "Could not get the package version from importlib or pkg_resources")
-+        __version__ = 'unknown'
-+    else:
-+        __version__ = pkg_resources.get_distribution(__name__).version
- 
- from .utils import LOG, TimeoutException
- from .threadstop import ThreadingTimeout, async_raise, threading_timeoutable
- from .signalstop import SignalTimeout, signal_timeoutable
- 
--# PEP 396 style version marker
--try:
--    __version__ = pkg_resources.get_distribution(__name__).version
--except:
--    LOG.warning("Could not get the package version from pkg_resources")
--    __version__ = 'unknown'
--
- __all__ = (
-     'ThreadingTimeout', 'async_raise', 'threading_timeoutable',
-     'SignalTimeout', 'signal_timeoutable'
-
-From a2f6bde8a29cd281577426800b186802c68dbd86 Mon Sep 17 00:00:00 2001
-From: Jonathan Kamens <jik@jik7>
-Date: Mon, 28 Jul 2025 09:13:25 -0400
-Subject: [PATCH 2/2] Import LOG before trying to use it
-
----
- src/stopit/__init__.py | 3 ++-
- 1 file changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/src/stopit/__init__.py b/src/stopit/__init__.py
-index d2fb01e..bbf7068 100644
---- a/src/stopit/__init__.py
-+++ b/src/stopit/__init__.py
-@@ -7,6 +7,8 @@
- Public resources from ``stopit``
- """
- 
-+from .utils import LOG, TimeoutException
-+
- try:
-     from importlib.metadata import version
-     __version__ = version(__name__)
-@@ -22,7 +24,6 @@
-     else:
-         __version__ = pkg_resources.get_distribution(__name__).version
- 
--from .utils import LOG, TimeoutException
- from .threadstop import ThreadingTimeout, async_raise, threading_timeoutable
- from .signalstop import SignalTimeout, signal_timeoutable
- 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3c5c2369bcd8..b5f1c4b9bd1d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -730,6 +730,7 @@ mapAliases {
   sqlalchemy_migrate = throw "'sqlalchemy_migrate' has been renamed to/replaced by 'sqlalchemy-migrate'"; # Converted to throw 2025-10-29
   steamship = throw "'steamship' has been removed because it is broken and unmaintained upstream"; # Added 2026-05-06
   stookalert = throw "'stookalert' has been removed because it is unmaintained upstream"; # Added 2026-08-04
+  stopit = throw "'stopit' has been removed because it is unused and broken"; # Added 2026-08-28
   strawberry-django = strawberry-graphql-django; # Added 2026-07-14
   subunit2sql = throw "subunit2sql has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   subunit = python-subunit; # added 2026-06-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d7085e093a0f..1817f0ecb08a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20059,8 +20059,6 @@ self: super: with self; {
 
   stop-words = callPackage ../development/python-modules/stop-words { };
 
-  stopit = callPackage ../development/python-modules/stopit { };
-
   storage3 = callPackage ../development/python-modules/storage3 { };
 
   stp = toPythonModule (pkgs.stp.override { python3 = self.python; });
