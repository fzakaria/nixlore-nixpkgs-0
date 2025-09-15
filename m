From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pypy: fix installPhase
Date: Mon, 15 Sep 2025 17:14:43 +0000
Message-ID: <442224.c3293164719@nixpkgs.nixlore.dev>
In-Reply-To: <442224@nixpkgs.nixlore.dev>
References: <442224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442224#issuecomment-3293164719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did something quick to test:

```
with import ./. { }; stdenv.mkDerivation {
  inherit (pypy3) pname version passthru;

  unpackPhase = ''
    mkdir $out
    cp -r ${pypy3}/* $out
    chmod -R +w $out
  '';

  installPhase = ''
    set -x
    # Create platform specific _sysconfigdata__*.py (eg: _sysconfigdata__linux_x86_64-linux-gnu.py)
    # Can be tested by building: pypy3Packages.bcrypt
    # Based on the upstream build code found here:
    # https://github.com/pypy/pypy/blob/release-pypy3.11-v7.3.20/pypy/tool/release/package.py#L176-L189
    # Upstream is not shipping config.guess, just take one from autoconf
    $out/bin/pypy3 -m sysconfig --generate-posix-vars HOST_GNU_TYPE "$(${autoconf}/share/autoconf/build-aux/config.guess)"
    buildir="$(cat pybuilddir.txt)"
    quadruplet=$(ls $buildir | sed -E 's/_sysconfigdata__(.*).py/\1/')
    cp "$buildir/_sysconfigdata__$quadruplet.py" $out/lib_pypy/
    ln -rs "$out/lib_pypy/_sysconfigdata__$quadruplet.py" $out/lib/pypy*/
  '';

  dontFixup = true;
}
```

```diff
diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
index 723f34740cd4..c0439aec18ed 100644
--- a/pkgs/development/interpreters/python/pypy/default.nix
+++ b/pkgs/development/interpreters/python/pypy/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   replaceVars,
   fetchurl,
+  autoconf,
   zlibSupport ? true,
   zlib,
   bzip2,
@@ -22,7 +23,13 @@
   db,
   xz,
   python-setup-hook,
-  optimizationLevel ? "jit",
+  optimizationLevel ? "1",
+  # extra args to pass to rpython when running pypy/goal/targetpypystandalone.py
+  # Using --no-compile does not work as pypy-c is then missing
+  # --no-backendopt does not work because lib_pypy is then missing
+  # To speed things up use:
+  rpythonArgs ? [ "--no-annotate" "--no-rtype" ],
+  # rpythonArgs ? [ ],
   boehmgc,
   # For the Python package set
   hash,
@@ -150,7 +157,7 @@
     # 3. ld -t (where it attaches the values in $LD_LIBRARY_PATH as -L arguments)
     # The first is disabled in Nix (and wouldn't work in the build sandbox or on NixOS anyway), and
     # the third was only introduced in Python 3.6 (see bugs.python.org/issue9998), so is not
-    # available when buliding PyPy (which is built using Python/PyPy 2.7).
+    # available when building PyPy (which is built using Python/PyPy 2.7).
     # The second requires SONAME to be set for the dynamic library for the second part not to fail.
     # As libsqlite3 stopped shipping with SONAME after the switch to autosetup (>= 3.50 in Nixpkgs;
     # see https://www.sqlite.org/src/forumpost/5a3b44f510df8ded). This makes the Python CFFI module
@@ -177,7 +184,10 @@
     ${pythonForPypy.interpreter} rpython/bin/rpython \
       --make-jobs="$NIX_BUILD_CORES" \
       -O${optimizationLevel} \
-      --batch pypy/goal/targetpypystandalone.py
+      --batch \
+      ${lib.concatStringsSep " " rpythonArgs} \
+      pypy/goal/targetpypystandalone.py \
+      ${lib.optionalString ((toString optimizationLevel) == "1") "--withoutmod-cpyext"}

     runHook postBuild
   '';
@@ -202,6 +212,17 @@
       if isPy38OrNewer then sitePackages else "lib/${libPrefix}/${sitePackages}"
     }/sitecustomize.py

+    # Create platform specific _sysconfigdata__*.py (eg: _sysconfigdata__linux_x86_64-linux-gnu.py)
+    # Can be tested by building: pypy3Packages.bcrypt
+    # Based on the upstream build code found here:
+    # https://github.com/pypy/pypy/blob/release-pypy3.11-v7.3.20/pypy/tool/release/package.py#L176-L189
+    # Upstream is not shipping config.guess, just take one from autoconf
+    $out/bin/pypy3 -m sysconfig --generate-posix-vars HOST_GNU_TYPE "$(${autoconf}/share/autoconf/build-aux/config.guess)"
+    buildir="$(cat pybuilddir.txt)"
+    quadruplet=$(ls $buildir | sed -E 's/_sysconfigdata__(.*).py/\1/')
+    cp "$buildir/_sysconfigdata__$quadruplet.py" $out/lib_pypy/
+    ln -rs "$out/lib_pypy/_sysconfigdata__$quadruplet.py" $out/lib/pypy*/
+
     runHook postInstall
   '';
```

Still need testing. When this works, I am going to commit it and push it onto this PR.
