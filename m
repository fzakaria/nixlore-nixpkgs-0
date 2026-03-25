From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maxima,maxima-ecl: migrate derivation to by-name, migrate override
Date: Wed, 25 Mar 2026 13:41:29 +0000
Message-ID: <503378.patch.6e2d634b642f@nixpkgs.nixlore.dev>
In-Reply-To: <503378@nixpkgs.nixlore.dev>
References: <503378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503378/commits/6e2d634b642fd36408edd481612570a160f5c14d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../math/maxima/5.47.0-CVE-2024-34490.patch   |  86 ------------
 .../science/math/maxima/default.nix           | 125 -----------------
 pkgs/by-name/ma/maxima-ecl/package.nix        |  17 +++
 .../ma/maxima/5.47.0-CVE-2024-34490.patch     |  86 ++++++++++++
 pkgs/by-name/ma/maxima/package.nix            | 126 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   7 -
 6 files changed, 229 insertions(+), 218 deletions(-)
 delete mode 100644 pkgs/applications/science/math/maxima/5.47.0-CVE-2024-34490.patch
 delete mode 100644 pkgs/applications/science/math/maxima/default.nix
 create mode 100644 pkgs/by-name/ma/maxima-ecl/package.nix
 create mode 100644 pkgs/by-name/ma/maxima/5.47.0-CVE-2024-34490.patch
 create mode 100644 pkgs/by-name/ma/maxima/package.nix

diff --git a/pkgs/applications/science/math/maxima/5.47.0-CVE-2024-34490.patch b/pkgs/applications/science/math/maxima/5.47.0-CVE-2024-34490.patch
deleted file mode 100644
index 008fe725fa89..000000000000
--- a/pkgs/applications/science/math/maxima/5.47.0-CVE-2024-34490.patch
+++ /dev/null
@@ -1,86 +0,0 @@
-Based on upstream https://sourceforge.net/p/maxima/code/ci/51704ccb090f6f971b641e4e0b7c1c22c4828bf7/
-adjusted to apply to 5.47.0
-
-diff --git a/src/gnuplot_def.lisp b/src/gnuplot_def.lisp
-index 80c174bd5..6fdc8da6d 100644
---- a/src/gnuplot_def.lisp
-+++ b/src/gnuplot_def.lisp
-@@ -286,7 +286,7 @@
-                (format nil "set term postscript eps color solid lw 2 size 16.4 cm, 12.3 cm font \",24\" ~a" gstrings)))
-      (if (getf plot-options :gnuplot_out_file)
-          (setq out-file (getf plot-options :gnuplot_out_file))
--         (setq out-file "maxplot.ps")))
-+         (setq out-file (format nil "~a.ps" (random-name 16)))))
-     ((eq (getf plot-options :gnuplot_term) '$dumb)
-      (if (getf plot-options :gnuplot_dumb_term_command)
-          (setq terminal-command
-@@ -294,7 +294,7 @@
-          (setq terminal-command "set term dumb 79 22"))
-      (if (getf plot-options :gnuplot_out_file)
-          (setq out-file (getf plot-options :gnuplot_out_file))
--         (setq out-file "maxplot.txt")))
-+         (setq out-file (format nil "~a.txt" (random-name 16)))))
-     ((eq (getf plot-options :gnuplot_term) '$default)
-      (if (getf plot-options :gnuplot_default_term_command)
-          (setq terminal-command
-diff --git a/src/plot.lisp b/src/plot.lisp
-index fb2b3136b..8877f7025 100644
---- a/src/plot.lisp
-+++ b/src/plot.lisp
-@@ -1755,16 +1755,24 @@ plot3d([cos(y)*(10.0+6*cos(x)), sin(y)*(10.0+6*cos(x)),-6*sin(x)],
- 
- (defvar $xmaxima_plot_command "xmaxima")
- 
-+;; random-file-name
-+;; Creates a random word of 'count' alphanumeric characters
-+(defun random-name (count)
-+  (let ((chars "0123456789abcdefghijklmnopqrstuvwxyz") (name ""))
-+    (setf *random-state* (make-random-state t))
-+    (dotimes (i count)
-+      (setq name (format nil "~a~a" name (aref chars (random 36)))))
-+    name))
-+
- (defun plot-set-gnuplot-script-file-name (options)
-   (let ((gnuplot-term (getf options :gnuplot_term))
- 	(gnuplot-out-file (getf options :gnuplot_out_file)))
-     (if (and (find (getf options :plot_format) '($gnuplot_pipes $gnuplot))
-              (eq gnuplot-term '$default) gnuplot-out-file)
- 	(plot-file-path gnuplot-out-file t options)
--      (plot-file-path
--       (format nil "maxout~d.~(~a~)"
--	       (getpid)
--               (ensure-string (getf options :plot_format))) nil options))))
-+      (plot-file-path (format nil "~a.~a" (random-name 16)
-+                              (ensure-string (getf options :plot_format)))
-+                      nil options))))
- 
- (defun plot-temp-file0 (file &optional (preserve-file nil))
-   (let ((filename 
-@@ -2577,9 +2585,13 @@ plot2d ( x^2+y^2 = 1, [x, -2, 2], [y, -2 ,2]);
-        (format dest "}~%"))
-   (format dest "}~%"))
- 
-+; TODO: Check whether this function is still being used (villate 20240325)
- (defun show-open-plot (ans file)
-   (cond ($show_openplot
--         (with-open-file (st1 (plot-temp-file (format nil "maxout~d.xmaxima" (getpid))) :direction :output :if-exists :supersede)
-+         (with-open-file
-+          (st1 (plot-temp-file
-+                (format nil "~a.xmaxima" (random-name 16)))
-+               :direction :output :if-exists :supersede)
-            (princ  ans st1))
-          ($system (concatenate 'string *maxima-prefix* 
-                                (if (string= *autoconf-windows* "true") "\\bin\\" "/bin/") 
-diff --git a/src/xmaxima_def.lisp b/src/xmaxima_def.lisp
-index b6513b564..5a13b6141 100644
---- a/src/xmaxima_def.lisp
-+++ b/src/xmaxima_def.lisp
-@@ -431,7 +431,7 @@
-         (format $pstream "}~%"))))))
- 
- (defmethod plot-shipout ((plot xmaxima-plot) options &optional output-file)
--  (let ((file (plot-file-path (format nil "maxout~d.xmaxima" (getpid)))))
-+  (let ((file (plot-file-path (format nil "~a.xmaxima" (random-name 16)))))
-     (cond ($show_openplot
-            (with-open-file (fl
-                             #+sbcl (sb-ext:native-namestring file)
diff --git a/pkgs/applications/science/math/maxima/default.nix b/pkgs/applications/science/math/maxima/default.nix
deleted file mode 100644
index 462ea5d853fd..000000000000
--- a/pkgs/applications/science/math/maxima/default.nix
+++ /dev/null
@@ -1,125 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  texinfo,
-  perl,
-  python3,
-  makeWrapper,
-  autoreconfHook,
-  rlwrap ? null,
-  tk ? null,
-  gnuplot ? null,
-  lisp-compiler,
-}:
-
-let
-  # Allow to remove some executables from the $PATH of the wrapped binary
-  searchPath = lib.makeBinPath (
-    lib.filter (x: x != null) [
-      lisp-compiler
-      rlwrap
-      tk
-      gnuplot
-    ]
-  );
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "maxima";
-  version = "5.47.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/maxima/maxima-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-kQQCGyT9U+jAOpg1CctC6TepJejAyFwzXXcJoU/UD3o=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    lisp-compiler
-    makeWrapper
-    python3
-    texinfo
-  ];
-
-  strictDeps = true;
-
-  nativeCheckInputs = [
-    gnuplot
-  ];
-
-  postPatch = ''
-    substituteInPlace doc/info/Makefile.am --replace "/usr/bin/env perl" "${perl}/bin/perl"
-  '';
-
-  postInstall = ''
-    # Make sure that maxima can find its runtime dependencies.
-    for prog in "$out/bin/"*; do
-      wrapProgram "$prog" --prefix PATH ":" "$out/bin:${searchPath}"
-    done
-    # Move documentation into the right place.
-    mkdir -p $out/share/doc
-    ln -s ../maxima/${finalAttrs.version}/doc $out/share/doc/maxima
-  ''
-  + (lib.optionalString (lisp-compiler.pname == "ecl") ''
-    cp src/binary-ecl/maxima.fas* "$out/lib/maxima/${finalAttrs.version}/binary-ecl/"
-  '');
-
-  patches = [
-    # fix path to info dir (see https://trac.sagemath.org/ticket/11348)
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/sagemath/sage/07d6c37d18811e2b377a9689790a7c5e24da16ba/build/pkgs/maxima/patches/infodir.patch";
-      sha256 = "09v64n60f7i6frzryrj0zd056lvdpms3ajky4f9p6kankhbiv21x";
-    })
-
-    # fix https://sourceforge.net/p/maxima/bugs/2596/
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/sagemath/sage/07d6c37d18811e2b377a9689790a7c5e24da16ba/build/pkgs/maxima/patches/matrixexp.patch";
-      sha256 = "06961hn66rhjijfvyym21h39wk98sfxhp051da6gz0n9byhwc6zg";
-    })
-
-    # undo https://sourceforge.net/p/maxima/code/ci/f5e9b0f7eb122c4e48ea9df144dd57221e5ea0ca
-    # see https://trac.sagemath.org/ticket/13364#comment:93
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/sagemath/sage/07d6c37d18811e2b377a9689790a7c5e24da16ba/build/pkgs/maxima/patches/undoing_true_false_printing_patch.patch";
-      sha256 = "0fvi3rcjv6743sqsbgdzazy9jb6r1p1yq63zyj9fx42wd1hgf7yx";
-    })
-
-    ./5.47.0-CVE-2024-34490.patch
-  ];
-
-  # The test suite is disabled since 5.42.2 because of the following issues:
-  #
-  #   Error(s) found:
-  #   /build/maxima-5.44.0/share/linearalgebra/rtest_matrixexp.mac problems:
-  #   (20 21 22)
-  #   Tests that were expected to fail but passed:
-  #   /build/maxima-5.44.0/share/vector/rtest_vect.mac problem:
-  #   (19)
-  #   3 tests failed out of 16,184 total tests.
-  #
-  # These failures don't look serious. It would be nice to fix them, but I
-  # don't know how and probably won't have the time to find out.
-  doCheck = false; # try to re-enable after next version update
-
-  enableParallelBuilding = true;
-
-  passthru = {
-    inherit lisp-compiler;
-  };
-
-  meta = {
-    description = "Computer algebra system";
-    homepage = "http://maxima.sourceforge.net";
-    license = lib.licenses.gpl2Plus;
-
-    longDescription = ''
-      Maxima is a fairly complete computer algebra system written in
-      lisp with an emphasis on symbolic computation. It is based on
-      DOE-MACSYMA and licensed under the GPL. Its abilities include
-      symbolic integration, 3D plotting, and an ODE solver.
-    '';
-    maintainers = with lib.maintainers; [ doronbehar ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/ma/maxima-ecl/package.nix b/pkgs/by-name/ma/maxima-ecl/package.nix
new file mode 100644
index 000000000000..9a7b347e3d91
--- /dev/null
+++ b/pkgs/by-name/ma/maxima-ecl/package.nix
@@ -0,0 +1,17 @@
+{
+  maxima,
+  ecl,
+  lisp-compiler ? ecl,
+  ...
+}@args:
+
+maxima.override (
+  {
+    inherit lisp-compiler;
+  }
+  // removeAttrs args [
+    "maxima"
+    "ecl"
+    "lisp-compiler"
+  ]
+)
diff --git a/pkgs/by-name/ma/maxima/5.47.0-CVE-2024-34490.patch b/pkgs/by-name/ma/maxima/5.47.0-CVE-2024-34490.patch
new file mode 100644
index 000000000000..008fe725fa89
--- /dev/null
+++ b/pkgs/by-name/ma/maxima/5.47.0-CVE-2024-34490.patch
@@ -0,0 +1,86 @@
+Based on upstream https://sourceforge.net/p/maxima/code/ci/51704ccb090f6f971b641e4e0b7c1c22c4828bf7/
+adjusted to apply to 5.47.0
+
+diff --git a/src/gnuplot_def.lisp b/src/gnuplot_def.lisp
+index 80c174bd5..6fdc8da6d 100644
+--- a/src/gnuplot_def.lisp
++++ b/src/gnuplot_def.lisp
+@@ -286,7 +286,7 @@
+                (format nil "set term postscript eps color solid lw 2 size 16.4 cm, 12.3 cm font \",24\" ~a" gstrings)))
+      (if (getf plot-options :gnuplot_out_file)
+          (setq out-file (getf plot-options :gnuplot_out_file))
+-         (setq out-file "maxplot.ps")))
++         (setq out-file (format nil "~a.ps" (random-name 16)))))
+     ((eq (getf plot-options :gnuplot_term) '$dumb)
+      (if (getf plot-options :gnuplot_dumb_term_command)
+          (setq terminal-command
+@@ -294,7 +294,7 @@
+          (setq terminal-command "set term dumb 79 22"))
+      (if (getf plot-options :gnuplot_out_file)
+          (setq out-file (getf plot-options :gnuplot_out_file))
+-         (setq out-file "maxplot.txt")))
++         (setq out-file (format nil "~a.txt" (random-name 16)))))
+     ((eq (getf plot-options :gnuplot_term) '$default)
+      (if (getf plot-options :gnuplot_default_term_command)
+          (setq terminal-command
+diff --git a/src/plot.lisp b/src/plot.lisp
+index fb2b3136b..8877f7025 100644
+--- a/src/plot.lisp
++++ b/src/plot.lisp
+@@ -1755,16 +1755,24 @@ plot3d([cos(y)*(10.0+6*cos(x)), sin(y)*(10.0+6*cos(x)),-6*sin(x)],
+ 
+ (defvar $xmaxima_plot_command "xmaxima")
+ 
++;; random-file-name
++;; Creates a random word of 'count' alphanumeric characters
++(defun random-name (count)
++  (let ((chars "0123456789abcdefghijklmnopqrstuvwxyz") (name ""))
++    (setf *random-state* (make-random-state t))
++    (dotimes (i count)
++      (setq name (format nil "~a~a" name (aref chars (random 36)))))
++    name))
++
+ (defun plot-set-gnuplot-script-file-name (options)
+   (let ((gnuplot-term (getf options :gnuplot_term))
+ 	(gnuplot-out-file (getf options :gnuplot_out_file)))
+     (if (and (find (getf options :plot_format) '($gnuplot_pipes $gnuplot))
+              (eq gnuplot-term '$default) gnuplot-out-file)
+ 	(plot-file-path gnuplot-out-file t options)
+-      (plot-file-path
+-       (format nil "maxout~d.~(~a~)"
+-	       (getpid)
+-               (ensure-string (getf options :plot_format))) nil options))))
++      (plot-file-path (format nil "~a.~a" (random-name 16)
++                              (ensure-string (getf options :plot_format)))
++                      nil options))))
+ 
+ (defun plot-temp-file0 (file &optional (preserve-file nil))
+   (let ((filename 
+@@ -2577,9 +2585,13 @@ plot2d ( x^2+y^2 = 1, [x, -2, 2], [y, -2 ,2]);
+        (format dest "}~%"))
+   (format dest "}~%"))
+ 
++; TODO: Check whether this function is still being used (villate 20240325)
+ (defun show-open-plot (ans file)
+   (cond ($show_openplot
+-         (with-open-file (st1 (plot-temp-file (format nil "maxout~d.xmaxima" (getpid))) :direction :output :if-exists :supersede)
++         (with-open-file
++          (st1 (plot-temp-file
++                (format nil "~a.xmaxima" (random-name 16)))
++               :direction :output :if-exists :supersede)
+            (princ  ans st1))
+          ($system (concatenate 'string *maxima-prefix* 
+                                (if (string= *autoconf-windows* "true") "\\bin\\" "/bin/") 
+diff --git a/src/xmaxima_def.lisp b/src/xmaxima_def.lisp
+index b6513b564..5a13b6141 100644
+--- a/src/xmaxima_def.lisp
++++ b/src/xmaxima_def.lisp
+@@ -431,7 +431,7 @@
+         (format $pstream "}~%"))))))
+ 
+ (defmethod plot-shipout ((plot xmaxima-plot) options &optional output-file)
+-  (let ((file (plot-file-path (format nil "maxout~d.xmaxima" (getpid)))))
++  (let ((file (plot-file-path (format nil "~a.xmaxima" (random-name 16)))))
+     (cond ($show_openplot
+            (with-open-file (fl
+                             #+sbcl (sb-ext:native-namestring file)
diff --git a/pkgs/by-name/ma/maxima/package.nix b/pkgs/by-name/ma/maxima/package.nix
new file mode 100644
index 000000000000..ab65bdd92b12
--- /dev/null
+++ b/pkgs/by-name/ma/maxima/package.nix
@@ -0,0 +1,126 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  texinfo,
+  perl,
+  python3,
+  makeWrapper,
+  autoreconfHook,
+  sbcl,
+  rlwrap ? null,
+  tk ? null,
+  gnuplot ? null,
+  lisp-compiler ? sbcl,
+}:
+
+let
+  # Allow to remove some executables from the $PATH of the wrapped binary
+  searchPath = lib.makeBinPath (
+    lib.filter (x: x != null) [
+      lisp-compiler
+      rlwrap
+      tk
+      gnuplot
+    ]
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "maxima";
+  version = "5.47.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/maxima/maxima-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-kQQCGyT9U+jAOpg1CctC6TepJejAyFwzXXcJoU/UD3o=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    lisp-compiler
+    makeWrapper
+    python3
+    texinfo
+  ];
+
+  strictDeps = true;
+
+  nativeCheckInputs = [
+    gnuplot
+  ];
+
+  postPatch = ''
+    substituteInPlace doc/info/Makefile.am --replace "/usr/bin/env perl" "${perl}/bin/perl"
+  '';
+
+  postInstall = ''
+    # Make sure that maxima can find its runtime dependencies.
+    for prog in "$out/bin/"*; do
+      wrapProgram "$prog" --prefix PATH ":" "$out/bin:${searchPath}"
+    done
+    # Move documentation into the right place.
+    mkdir -p $out/share/doc
+    ln -s ../maxima/${finalAttrs.version}/doc $out/share/doc/maxima
+  ''
+  + (lib.optionalString (lisp-compiler.pname == "ecl") ''
+    cp src/binary-ecl/maxima.fas* "$out/lib/maxima/${finalAttrs.version}/binary-ecl/"
+  '');
+
+  patches = [
+    # fix path to info dir (see https://trac.sagemath.org/ticket/11348)
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/sagemath/sage/07d6c37d18811e2b377a9689790a7c5e24da16ba/build/pkgs/maxima/patches/infodir.patch";
+      sha256 = "09v64n60f7i6frzryrj0zd056lvdpms3ajky4f9p6kankhbiv21x";
+    })
+
+    # fix https://sourceforge.net/p/maxima/bugs/2596/
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/sagemath/sage/07d6c37d18811e2b377a9689790a7c5e24da16ba/build/pkgs/maxima/patches/matrixexp.patch";
+      sha256 = "06961hn66rhjijfvyym21h39wk98sfxhp051da6gz0n9byhwc6zg";
+    })
+
+    # undo https://sourceforge.net/p/maxima/code/ci/f5e9b0f7eb122c4e48ea9df144dd57221e5ea0ca
+    # see https://trac.sagemath.org/ticket/13364#comment:93
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/sagemath/sage/07d6c37d18811e2b377a9689790a7c5e24da16ba/build/pkgs/maxima/patches/undoing_true_false_printing_patch.patch";
+      sha256 = "0fvi3rcjv6743sqsbgdzazy9jb6r1p1yq63zyj9fx42wd1hgf7yx";
+    })
+
+    ./5.47.0-CVE-2024-34490.patch
+  ];
+
+  # The test suite is disabled since 5.42.2 because of the following issues:
+  #
+  #   Error(s) found:
+  #   /build/maxima-5.44.0/share/linearalgebra/rtest_matrixexp.mac problems:
+  #   (20 21 22)
+  #   Tests that were expected to fail but passed:
+  #   /build/maxima-5.44.0/share/vector/rtest_vect.mac problem:
+  #   (19)
+  #   3 tests failed out of 16,184 total tests.
+  #
+  # These failures don't look serious. It would be nice to fix them, but I
+  # don't know how and probably won't have the time to find out.
+  doCheck = false; # try to re-enable after next version update
+
+  enableParallelBuilding = true;
+
+  passthru = {
+    inherit lisp-compiler;
+  };
+
+  meta = {
+    description = "Computer algebra system";
+    homepage = "http://maxima.sourceforge.net";
+    license = lib.licenses.gpl2Plus;
+
+    longDescription = ''
+      Maxima is a fairly complete computer algebra system written in
+      lisp with an emphasis on symbolic computation. It is based on
+      DOE-MACSYMA and licensed under the GPL. Its abilities include
+      symbolic integration, 3D plotting, and an ODE solver.
+    '';
+    maintainers = with lib.maintainers; [ doronbehar ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f864001a47cc..5675f04cf75c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11579,13 +11579,6 @@ with pkgs;
 
   gap-full = lowPrio (gap.override { packageSet = "full"; });
 
-  maxima = callPackage ../applications/science/math/maxima {
-    lisp-compiler = sbcl;
-  };
-  maxima-ecl = maxima.override {
-    lisp-compiler = ecl;
-  };
-
   ### SCIENCE / MISC
 
   boinc-headless = boinc.override { headless = true; };
