From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] python2: remove from top level, isolate to resholve
Date: Sun, 03 May 2026 21:30:23 +0000
Message-ID: <516241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516241
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: Co-authored by claude code

Progress on #515180: instead of dropping resholve immediately to unblock Python 2 removal, this PR isolates Python 2 inside resholve so the rest of nixpkgs can move on without breaking resholve users.

Removes Python 2 (`python27`, `python2`, `python27Packages`, `python2Packages`, `python27Full`, `python2Full`) from the top-level `pkgs` namespace. All accesses now hit informative throws in `pkgs/top-level/aliases.nix` directing users to `python3`.

`resholve` is the only consumer of Python 2 left in nixpkgs. Its python27 derivation, the cpython 2.7 source + patches, the python2 build infrastructure (`mk-python-derivation.nix`, the `pip`/`setuptools`/`wheel`/`bootstrapped-pip` overlay), and resholve's own python2 build deps are consolidated under `pkgs/development/misc/resholve/`. resholve constructs its python27 internally (not exposed via `pythonInterpreters.python27` either).

Treewide cleanup: removed the `isPy27` and `isPy2` flag definitions from `passthrufun.nix` and the `inherit … isPy27` from `python-packages-base.nix`, along with `isPy27` callPackage args, `disabled = isPy27`, `lib.optionals isPy27 […]`, `lib.optionalAttrs isPy27 { … }`, and `or isPy27` patterns across **64 python module files** plus `pkgs/by-name/re/replacement` and `top-level/python-packages.nix`. `passthrufun.nix` is now python3-only in shape.

Manual cleanup: dropped `python27Packages`/`python2Packages`/`pythonPackages` mentions from `doc/languages-frameworks/python.section.md` and stripped Python-2-specific notes/comments from the venvShellHook example and the interpreter overview.

resholve's `.drv` and store path are byte-identical to before this branch.

Tracking #479927. Needs branch off and release notes

### Deferred follow-ups (patches below)

The following changes were originally part of this branch but have been split out so this PR can land first; they're attached as patches at the bottom of this description and can be applied with `git am`. They depend on this PR (top-level python2 removal + isPy27 cleanup) being merged first.

- **`cvs2svn: drop`** — only consumer of `pypy2Packages` in nixpkgs.
- **`fbpanel: drop`** — pypy2-only build-time dep, unmaintained for years.
- **`writePyPy2`, `writePyPy2Bin`: drop** — only consumers were commented-out tests.
- **`pypy27`: drop from top level, keep for bootstrap-only** — pypy310/pypy311 still need a Python 2 bootstrap because RPython (PyPy's translator) is a Python 2 dialect — confirmed against upstream as of PyPy 7.3.20 (see [PyPy build docs](https://doc.pypy.org/en/latest/build.html), [RPython 3 considerations](https://github.com/pypy/pypy/wiki/RPython-3-considerations)). `pypy27` and `pypy27_prebuilt` therefore stay defined inside `pythonInterpreters` but are not exposed at top level. A passthru-only `overrideAttrs` on `pypy27` replaces its cross-compile splice fields (`pythonOnBuildFor*`/`pythonOnHostForHost`/`pythonOnTargetForTarget`) with throws + `self`, which avoids requiring `pkgsBuildHost.pypy27` at top level. `pypy310`/`pypy311` `.drv` hashes are byte-identical before and after.
- **`python: do not apply python2Extension overlay`** — drops the global `python2Extension` (the python2-only `pip`/`setuptools`/`wheel`/`bootstrapped-pip` overlay) from `passthrufun.nix`. Depends on the `pypy27` patch above: while `pypy27`/`pypy27Packages` remain at top level, evaluating `pypy27Packages.setuptools` needs the python2-compatible setuptools that this overlay provides, so the global application has to stay until pypy27 moves to bootstrap-only (where it manages its own overlay locally).

`0001-cvs2svn-drop.patch`
```diff
From d2dd1f0b0dc667bf57daf419cd4e920dfcb5854b Mon Sep 17 00:00:00 2001
From: Aliaksandr <grubian2@gmail.com>
Date: Mon, 4 May 2026 00:43:55 +0300
Subject: [PATCH] cvs2svn: drop

---
 pkgs/by-name/cv/cvs2svn/package.nix | 57 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/cv/cvs2svn/package.nix

diff --git a/pkgs/by-name/cv/cvs2svn/package.nix b/pkgs/by-name/cv/cvs2svn/package.nix
deleted file mode 100644
index dda94579cf48..000000000000
--- a/pkgs/by-name/cv/cvs2svn/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  fetchurl,
-  makeWrapper,
-  pypy2Packages,
-  cvs,
-  subversion,
-  git,
-  breezy,
-  installShellFiles,
-}:
-
-pypy2Packages.buildPythonApplication rec {
-  pname = "cvs2svn";
-  version = "2.5.0";
-  format = "setuptools";
-
-  src = fetchurl {
-    url = "https://github.com/mhagger/cvs2svn/releases/download/${version}/cvs2svn-${version}.tar.gz";
-    sha256 = "1ska0z15sjhyfi860rjazz9ya1gxbf5c0h8dfqwz88h7fccd22b4";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    installShellFiles
-  ];
-
-  nativeCheckInputs = [
-    subversion
-    git
-    breezy
-  ];
-
-  checkPhase = "${pypy2Packages.python.interpreter} run-tests.py";
-
-  doCheck = false; # Couldn't find node 'transaction...' in expected output tree
-
-  postInstall = ''
-    for i in bzr svn git; do
-      wrapProgram $out/bin/cvs2$i \
-          --prefix PATH : "${lib.makeBinPath [ cvs ]}"
-      $out/bin/cvs2$i --man > csv2$i.1
-      installManPage csv2$i.1
-    done
-  '';
-
-  meta = {
-    description = "Tool to convert CVS repositories to Subversion repositories";
-    homepage = "https://github.com/mhagger/cvs2svn";
-    maintainers = with lib.maintainers; [
-      makefu
-      viraptor
-    ];
-    platforms = lib.platforms.unix;
-    license = lib.licenses.asl20;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 42adad6933fb..5a002446a68e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -586,6 +586,7 @@ mapAliases {
   curl-impersonate-ff = throw "curl-impersonate-ff has been removed because it is unmaintained upstream and has vulnerable dependencies. Use curl-impersonate instead."; # Added 2025-11-02
   curlHTTP3 = warnAlias "'curlHTTP3' has been removed, as 'curl' now has HTTP/3 support enabled by default" curl; # Added 2025-08-22
   cvemap = vulnx; # Added 2026-04-19
+  cvs2svn = throw "cvs2svn has been removed because it required pypy2/python2, which is no longer supported in nixpkgs"; # Added 2026-05-04
   cwe-client-cli = throw "cwe-client-cli has been removed because it is archived and has unclear licensing"; # Added 2026-01-10
   cyber = throw "cyber has been removed, as it does not build with supported Zig versions"; # Added 2025-08-09
   dale = throw "dale has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
-- 
2.53.0

```
`0002-fbpanel-drop.patch`
```diff
From f31fa74d7f64326b881aaa4d4a77aa41b5c18749 Mon Sep 17 00:00:00 2001
From: Aliaksandr <grubian2@gmail.com>
Date: Sun, 3 May 2026 23:40:58 +0300
Subject: [PATCH] fbpanel: drop

---
 pkgs/by-name/fb/fbpanel/package.nix | 67 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 67 deletions(-)
 delete mode 100644 pkgs/by-name/fb/fbpanel/package.nix

diff --git a/pkgs/by-name/fb/fbpanel/package.nix b/pkgs/by-name/fb/fbpanel/package.nix
deleted file mode 100644
index 85ab03cc543f..000000000000
--- a/pkgs/by-name/fb/fbpanel/package.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  libx11,
-  libxmu,
-  libxpm,
-  gtk2,
-  libpng,
-  libjpeg,
-  libtiff,
-  librsvg,
-  gdk-pixbuf,
-  gdk-pixbuf-xlib,
-  pypy2,
-}:
-
-stdenv.mkDerivation {
-  pname = "fbpanel";
-  version = "7.0";
-  src = fetchFromGitHub {
-    owner = "aanatoly";
-    repo = "fbpanel";
-    rev = "478754b687e2b48b111507ea22e8e2a001be5199";
-    hash = "sha256-+KcVcrh1aV6kjLGyiDnRHXSzJfelXWrhJS0DitG4yPA=";
-  };
-  nativeBuildInputs = [
-    pkg-config
-    pypy2
-  ];
-  buildInputs = [
-    libx11
-    libxmu
-    libxpm
-    gtk2
-    libpng
-    libjpeg
-    libtiff
-    librsvg
-    gdk-pixbuf
-    gdk-pixbuf-xlib.dev
-  ];
-
-  preConfigure = ''
-    sed -re '1i#!${pypy2}/bin/pypy' -i configure .config/*.py
-    sed -re 's/\<out\>/outputredirect/g' -i .config/rules.mk
-    sed -i 's/struct\ \_plugin_instance \*stam\;//' panel/plugin.h
-  '';
-
-  makeFlags = [ "V=1" ];
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error"
-    "-Wno-error=incompatible-pointer-types" # not implied by -Wno-error
-    "-I${gdk-pixbuf-xlib.dev}/include/gdk-pixbuf-2.0"
-  ];
-
-  meta = {
-    description = "Stand-alone panel";
-    maintainers = with lib.maintainers; [ raskin ];
-    platforms = lib.platforms.linux;
-    license = lib.licenses.mit;
-    mainProgram = "fbpanel";
-  };
-
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5a002446a68e..e82b3808e0a5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -698,6 +698,7 @@ mapAliases {
   faustPhysicalModeling = warnAlias "'faustPhysicalModeling' has been renamed to 'faust-physicalmodeling'" faust-physicalmodeling; # Added 2026-02-08
   faustStk = throw "'faustStk' has been renamed to/replaced by 'faustPhysicalModeling'"; # Converted to throw 2025-10-27
   fbjni = throw "fbjni has been removed, as it was broken"; # Added 2025-08-25
+  fbpanel = throw "fbpanel has been removed, as it relies on pypy2"; # Added 2026-05-03
   fcitx5-catppuccin = throw "'fcitx5-catppuccin' has been renamed to/replaced by 'catppuccin-fcitx5'"; # Converted to throw 2025-10-27
   fcitx5-chinese-addons = throw "'fcitx5-chinese-addons' has been renamed to/replaced by 'qt6Packages.fcitx5-chinese-addons'"; # Converted to throw 2025-10-27
   fcitx5-configtool = throw "'fcitx5-configtool' has been renamed to/replaced by 'qt6Packages.fcitx5-configtool'"; # Converted to throw 2025-10-27
-- 
2.53.0

```
`0003-writePyPy2-writePyPy2Bin-drop.patch`
```diff
From 0de2ceac86c28dd2f7a90ccee7fd719c0d11d69f Mon Sep 17 00:00:00 2001
From: Aliaksandr <grubian2@gmail.com>
Date: Sun, 3 May 2026 23:58:04 +0300
Subject: [PATCH] writePyPy2, writePyPy2Bin: drop

---
 pkgs/build-support/writers/scripts.nix | 31 +++-----------------------
 pkgs/build-support/writers/test.nix    | 22 ------------------
 2 files changed, 3 insertions(+), 50 deletions(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 43880c62ccaf..7d7a281aa5c2 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1199,7 +1199,7 @@ rec {
       ])
       // {
         interpreter =
-          if pythonPackages != pkgs.pypy2Packages || pythonPackages != pkgs.pypy3Packages then
+          if pythonPackages != pkgs.pypy3Packages then
             if libraries == [ ] then
               python.interpreter
             else if (lib.isFunction libraries) then
@@ -1216,33 +1216,8 @@ rec {
       }
     ) name;
 
-  /**
-    writePyPy2 takes a name an attributeset with libraries and some pypy2 sourcecode and
-    returns an executable
-
-    # Examples
-    :::{.example}
-    ## `pkgs.writers.writePyPy2` usage example
-
-    ```nix
-    writePyPy2 "test_pypy2" { libraries = [ pkgs.pypy2Packages.enum ]; } ''
-      from enum import Enum
-
-      class Test(Enum):
-          a = "success"
-
-      print Test.a
-    ''
-    ```
-
-    :::
-  */
-  writePyPy2 = makePythonWriter pkgs.pypy2 pkgs.pypy2Packages buildPackages.pypy2Packages;
-
-  /**
-    writePyPy2Bin takes the same arguments as writePyPy2 but outputs a directory (like writeScriptBin)
-  */
-  writePyPy2Bin = name: writePyPy2 "/bin/${name}";
+  writePyPy2 = throw "writePyPy2 has been removed; PyPy 2 (Python 2) is end-of-life. Use `writePyPy3` instead."; # Added 2026-05-03
+  writePyPy2Bin = throw "writePyPy2Bin has been removed; PyPy 2 (Python 2) is end-of-life. Use `writePyPy3Bin` instead."; # Added 2026-05-03
 
   /**
     writePython3 takes a name an attributeset with libraries and some python3 sourcecode and
diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
index 3b8b449d7585..52b15e4d3136 100644
--- a/pkgs/build-support/writers/test.nix
+++ b/pkgs/build-support/writers/test.nix
@@ -180,15 +180,6 @@ recurseIntoAttrs {
 
     # Commented out because of this issue: https://github.com/NixOS/nixpkgs/issues/39356
 
-    #pypy2 = expectSuccessBin (writePyPy2Bin "test-writers-pypy2-bin" { libraries = [ pypy2Packages.enum ]; } ''
-    #  from enum import Enum
-    #
-    #  class Test(Enum):
-    #      a = "success"
-    #
-    #  print Test.a
-    #'');
-
     #pypy3 = expectSuccessBin (writePyPy3Bin "test-writers-pypy3-bin" { libraries = [ pypy3Packages.pyyaml ]; } ''
     #  import yaml
     #
@@ -352,15 +343,6 @@ recurseIntoAttrs {
 
     # Commented out because of this issue: https://github.com/NixOS/nixpkgs/issues/39356
 
-    #pypy2 = expectSuccessBin (writePyPy2Bin "test-writers-pypy2-bin" { libraries = [ pypy2Packages.enum ]; } ''
-    #  from enum import Enum
-    #
-    #  class Test(Enum):
-    #      a = "success"
-    #
-    #  print Test.a
-    #'');
-
     #pypy3 = expectSuccessBin (writePyPy3Bin "test-writers-pypy3-bin" { libraries = [ pypy3Packages.pyyaml ]; } ''
     #  import yaml
     #
@@ -397,10 +379,6 @@ recurseIntoAttrs {
     #   |> printfn "%s"
     # '');
 
-    #pypy2NoLibs = expectSuccess (writePyPy2 "test-writers-pypy2-no-libs" {} ''
-    #  print("success")
-    #'');
-
     python3NoLibs = expectSuccess (
       writePython3 "test-writers-python3-no-libs" { } ''
         print("success")
-- 
2.53.0

```
`0004-pypy27-drop-from-top-level-keep-for-bootstrap-only.patch`
```diff
From 4123e70d0b4d393db836cd7490ecf29501a37a0e Mon Sep 17 00:00:00 2001
From: Aliaksandr <grubian2@gmail.com>
Date: Sun, 3 May 2026 23:59:11 +0300
Subject: [PATCH] pypy27: drop from top level, keep for bootstrap-only

---
 doc/doc-support/python-interpreter-table.nix  |  9 +++-
 .../interpreters/python/default.nix           | 49 +++++++++++++------
 .../python/python-packages-base.nix           |  3 +-
 pkgs/top-level/aliases.nix                    |  5 ++
 pkgs/top-level/all-packages.nix               |  6 ---
 5 files changed, 49 insertions(+), 23 deletions(-)

diff --git a/doc/doc-support/python-interpreter-table.nix b/doc/doc-support/python-interpreter-table.nix
index 84e6c7003616..597f5615e375 100644
--- a/doc/doc-support/python-interpreter-table.nix
+++ b/doc/doc-support/python-interpreter-table.nix
@@ -14,8 +14,15 @@ let
       - `_prebuilt` interpreters are used for bootstrapping internally.
       - `python3Minimal` contains python packages, left behind conservatively.
       - `rustpython` lacks `pythonVersion` and `implementation`.
+
+      The `pkgs ? ${name}` check filters out names that exist in
+      `pythonInterpreters` but not at the top level (e.g. `pypy27`, kept
+      for bootstrapping). `tryEval` additionally guards against throw
+      aliases when `allowAliases = true`.
     */
-    (lib.strings.match "(pypy|python)([[:digit:]]*)" name) != null;
+    (lib.strings.match "(pypy|python)([[:digit:]]*)" name) != null
+    && pkgs ? ${name}
+    && (builtins.tryEval pkgs.${name}).success;
 
   interpreterName =
     pname:
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 996ccf37395e..1ef5b3c7f7f4 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -104,20 +104,39 @@
           pname = "python3-minimal";
         });
 
-    pypy27 = callPackage ./pypy {
-      self = __splicedPackages.pypy27;
-      sourceVersion = {
-        major = "7";
-        minor = "3";
-        patch = "19";
-      };
+    # Bootstrap-only: RPython (PyPy's translator) is Python 2.7. Drop pypy27
+    # and pypy27_prebuilt once pypy3 can self-host.
+    # https://doc.pypy.org/en/latest/build.html
+    pypy27 =
+      let
+        pypy27' =
+          (callPackage ./pypy {
+            self = __splicedPackages.pythonInterpreters.pypy27;
+            sourceVersion = {
+              major = "7";
+              minor = "3";
+              patch = "19";
+            };
 
-      hash = "sha256-hwPNywH5+Clm3UO2pgGPFAOZ21HrtDwSXB+aIV57sAM=";
-      pythonVersion = "2.7";
-      db = db.override { dbmSupport = !stdenv.hostPlatform.isDarwin; };
-      python = __splicedPackages.pythonInterpreters.pypy27_prebuilt;
-      inherit passthruFun;
-    };
+            hash = "sha256-hwPNywH5+Clm3UO2pgGPFAOZ21HrtDwSXB+aIV57sAM=";
+            pythonVersion = "2.7";
+            db = db.override { dbmSupport = !stdenv.hostPlatform.isDarwin; };
+            python = __splicedPackages.pythonInterpreters.pypy27_prebuilt;
+            inherit passthruFun;
+          }).overrideAttrs
+            (old: {
+              # Override splice lookups in passthru only — keeps pypy3 hashes stable
+              # while avoiding the removed `pkgsBuildHost.pypy27`.
+              passthru = old.passthru // {
+                pythonOnBuildForBuild = throw "pypy27 is bootstrap-only and does not support cross compilation";
+                pythonOnBuildForHost = pypy27';
+                pythonOnBuildForTarget = throw "pypy27 is bootstrap-only and does not support cross compilation";
+                pythonOnHostForHost = pypy27';
+                pythonOnTargetForTarget = pypy27';
+              };
+            });
+      in
+      pypy27';
 
     pypy310 = callPackage ./pypy {
       self = __splicedPackages.pypy310;
@@ -130,7 +149,7 @@
       hash = "sha256-p8IpMLkY9Ahwhl7Yp0FH9ENO+E09bKKzweupNV1JKcg=";
       pythonVersion = "3.10";
       db = db.override { dbmSupport = !stdenv.hostPlatform.isDarwin; };
-      python = __splicedPackages.pypy27;
+      python = __splicedPackages.pythonInterpreters.pypy27;
       inherit passthruFun;
     };
 
@@ -145,7 +164,7 @@
       hash = "sha256-d4bdp2AAPi6nQJwQN+UCAMV47EJ84CRaxM11hxCyBvs=";
       pythonVersion = "3.11";
       db = db.override { dbmSupport = !stdenv.hostPlatform.isDarwin; };
-      python = __splicedPackages.pypy27;
+      python = __splicedPackages.pythonInterpreters.pypy27;
       inherit passthruFun;
     };
 
diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 000b23a6955a..7633ddeb2126 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -105,7 +105,8 @@ let
     if python.isPy3k then
       ./mk-python-derivation.nix
     else
-      # Python 2 build infrastructure lives with its only consumers (resholve, pypy27).
+      # Python 2 build infrastructure lives with its only consumer (resholve)
+      # and the internal pypy27 bootstrap (used to translate pypy3).
       ../../misc/resholve/python2/mk-python-derivation.nix;
 
   buildPythonPackage = makeOverridablePythonPackage (
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e82b3808e0a5..a14d6270d585 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1740,6 +1740,11 @@ mapAliases {
   pyload-ng = throw "'pyload-ng' has been removed due to vulnerabilities and being unmaintained"; # Added 2026-03-21
   pyo3-pack = throw "'pyo3-pack' has been renamed to/replaced by 'maturin'"; # Converted to throw 2025-10-27
   pypolicyd-spf = throw "'pypolicyd-spf' has been renamed to/replaced by 'spf-engine'"; # Converted to throw 2025-10-27
+  pypy2 = throw "pypy2 has been removed; PyPy 2 (Python 2) is end-of-life. Use `pypy3` instead."; # Added 2026-05-03
+  pypy2Packages = throw "pypy2Packages has been removed; PyPy 2 is end-of-life. Use `pypy3Packages` instead."; # Added 2026-05-03
+  pypy27 = throw "pypy27 has been removed; PyPy 2.7 (Python 2) is end-of-life. Use `pypy3` instead."; # Added 2026-05-03
+  pypy27Packages = throw "pypy27Packages has been removed; PyPy 2.7 is end-of-life. Use `pypy3Packages` instead."; # Added 2026-05-03
+  pypy = throw "pypy was previously pointing to `pypy2`; use `pypy3` instead"; # Added 2026-05-03
   python2 = throw "python2 has been removed; Python 2 is end-of-life. Use `python3` instead."; # Added 2026-05-03
   python2Full = throw "python2Full has been removed; Python 2 is end-of-life. Use `python3` instead."; # Added 2026-05-03
   python2Packages = throw "python2Packages has been removed; Python 2 is end-of-life. Use `python3Packages` instead."; # Added 2026-05-03
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40e2f24e4193..2f76d4c8f8e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5000,8 +5000,6 @@ with pkgs;
   # pythonPackages further below, but assigned here because they need to be in sync
   python3Packages = dontRecurseIntoAttrs python313Packages;
 
-  pypy = pypy2;
-  pypy2 = pypy27;
   pypy3 = pypy311;
 
   # Python interpreter that is build with all modules, including tkinter.
@@ -5032,7 +5030,6 @@ with pkgs;
     python314
     python315
     python3Minimal
-    pypy27
     pypy310
     pypy311
     ;
@@ -5046,9 +5043,6 @@ with pkgs;
   python313Packages = recurseIntoAttrs python313.pkgs;
   python314Packages = recurseIntoAttrs python314.pkgs;
   python315Packages = python315.pkgs;
-  pypyPackages = pypy.pkgs;
-  pypy2Packages = pypy2.pkgs;
-  pypy27Packages = pypy27.pkgs;
   pypy3Packages = pypy3.pkgs;
   pypy310Packages = pypy310.pkgs;
   pypy311Packages = pypy311.pkgs;
-- 
2.53.0

```
`0005-python-do-not-apply-python2Extension-overlay.patch`
```diff
From 9446c6c5537c030bef4f9f219cd537bc5ed82584 Mon Sep 17 00:00:00 2001
From: Aliaksandr <grubian2@gmail.com>
Date: Mon, 4 May 2026 00:05:54 +0300
Subject: [PATCH] python: do not apply python2Extension overlay

---
 pkgs/development/interpreters/python/passthrufun.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/interpreters/python/passthrufun.nix b/pkgs/development/interpreters/python/passthrufun.nix
index 1bb120cb8165..3008c569ee0e 100644
--- a/pkgs/development/interpreters/python/passthrufun.nix
+++ b/pkgs/development/interpreters/python/passthrufun.nix
@@ -77,17 +77,12 @@ let
             };
             hooks = import ./hooks/default.nix;
             keep = self: hooks self { };
-            optionalExtensions = cond: as: lib.optionals cond as;
             pythonExtension = import ../../../top-level/python-packages.nix;
-            python2Extension = import ../../misc/resholve/python2-packages.nix;
             extensions = lib.composeManyExtensions (
               [
                 hooks
                 pythonExtension
               ]
-              ++ (optionalExtensions (!self.isPy3k) [
-                python2Extension
-              ])
               ++ pythonPackagesExtensions
               ++ [
                 overrides
-- 
2.53.0

```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516241
base-commit: eb72e3691d9442680242793f3548573a2704b90f
