From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonDocs: 3.14.8 -> 3.15.0
Date: Tue, 13 Oct 2026 07:55:35 +0000
Message-ID: <573519.patch.3ea6ae89274c@nixpkgs.nixlore.dev>
In-Reply-To: <573519@nixpkgs.nixlore.dev>
References: <573519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573519/commits/3ea6ae89274cfdf560521f646c280f1c5889533b
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/cpython/docs/3.14-html.nix         | 26 -------------------
 .../python/cpython/docs/3.14-texinfo.nix      | 26 -------------------
 .../python/cpython/docs/3.14-text.nix         | 26 -------------------
 .../python/cpython/docs/3.15-html.nix         | 26 +++++++++++++++++++
 .../python/cpython/docs/3.15-texinfo.nix      | 26 +++++++++++++++++++
 .../python/cpython/docs/3.15-text.nix         | 26 +++++++++++++++++++
 .../python/cpython/docs/default.nix           |  6 ++---
 7 files changed, 81 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/development/interpreters/python/cpython/docs/3.14-html.nix
 delete mode 100644 pkgs/development/interpreters/python/cpython/docs/3.14-texinfo.nix
 delete mode 100644 pkgs/development/interpreters/python/cpython/docs/3.14-text.nix
 create mode 100644 pkgs/development/interpreters/python/cpython/docs/3.15-html.nix
 create mode 100644 pkgs/development/interpreters/python/cpython/docs/3.15-texinfo.nix
 create mode 100644 pkgs/development/interpreters/python/cpython/docs/3.15-text.nix

diff --git a/pkgs/development/interpreters/python/cpython/docs/3.14-html.nix b/pkgs/development/interpreters/python/cpython/docs/3.14-html.nix
deleted file mode 100644
index 9fd38c1dbb5f..000000000000
--- a/pkgs/development/interpreters/python/cpython/docs/3.14-html.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-# This file was generated and will be overwritten by ./generate.sh
-
-{
-  stdenv,
-  fetchurl,
-  lib,
-}:
-
-stdenv.mkDerivation {
-  pname = "python314-docs-html";
-  version = "3.14.8";
-
-  src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.14.8/python-3.14.8-docs-html.tar.bz2";
-    sha256 = "sha256-+6/XHOClP7P9hMtWq2YOgTh6iGvT+tqJhkekN7lCxT0=";
-  };
-  installPhase = ''
-    mkdir -p $out/share/doc/python314
-    cp -R ./ $out/share/doc/python314/html
-  '';
-  meta = {
-    maintainers = with lib.maintainers; [
-      panicgh
-    ];
-  };
-}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.14-texinfo.nix b/pkgs/development/interpreters/python/cpython/docs/3.14-texinfo.nix
deleted file mode 100644
index 5650e9abf695..000000000000
--- a/pkgs/development/interpreters/python/cpython/docs/3.14-texinfo.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-# This file was generated and will be overwritten by ./generate.sh
-
-{
-  stdenv,
-  fetchurl,
-  lib,
-}:
-
-stdenv.mkDerivation {
-  pname = "python314-docs-texinfo";
-  version = "3.14.8";
-
-  src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.14.8/python-3.14.8-docs-texinfo.tar.bz2";
-    sha256 = "sha256-xSzL8/kZRFhsaqpFDAtI5G6cGEuB8Q1tqeuUtVRiGPY=";
-  };
-  installPhase = ''
-    mkdir -p $out/share/info
-    cp ./python.info $out/share/info
-  '';
-  meta = {
-    maintainers = with lib.maintainers; [
-      panicgh
-    ];
-  };
-}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.14-text.nix b/pkgs/development/interpreters/python/cpython/docs/3.14-text.nix
deleted file mode 100644
index 21b857a816d6..000000000000
--- a/pkgs/development/interpreters/python/cpython/docs/3.14-text.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-# This file was generated and will be overwritten by ./generate.sh
-
-{
-  stdenv,
-  fetchurl,
-  lib,
-}:
-
-stdenv.mkDerivation {
-  pname = "python314-docs-text";
-  version = "3.14.8";
-
-  src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.14.8/python-3.14.8-docs-text.tar.bz2";
-    sha256 = "sha256-gZe6uz50Mb/eCpy3lnNZb38jArG4P6B3taEtLsjRDr8=";
-  };
-  installPhase = ''
-    mkdir -p $out/share/doc/python314
-    cp -R ./ $out/share/doc/python314/text
-  '';
-  meta = {
-    maintainers = with lib.maintainers; [
-      panicgh
-    ];
-  };
-}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix b/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix
new file mode 100644
index 000000000000..f05fa8a4ad06
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix
@@ -0,0 +1,26 @@
+# This file was generated and will be overwritten by ./generate.sh
+
+{
+  stdenv,
+  fetchurl,
+  lib,
+}:
+
+stdenv.mkDerivation {
+  pname = "python315-docs-html";
+  version = "3.15.0";
+
+  src = fetchurl {
+    url = "https://www.python.org/ftp/python/doc/3.15.0/python-3.15.0-docs-html.tar.bz2";
+    sha256 = "sha256-jJE8LrZaFEQCw/aS3h/LDMeebauP+W9ASIBIbHUnfIQ=";
+  };
+  installPhase = ''
+    mkdir -p $out/share/doc/python315
+    cp -R ./ $out/share/doc/python315/html
+  '';
+  meta = {
+    maintainers = with lib.maintainers; [
+      panicgh
+    ];
+  };
+}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.15-texinfo.nix b/pkgs/development/interpreters/python/cpython/docs/3.15-texinfo.nix
new file mode 100644
index 000000000000..d685b47bbd83
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/docs/3.15-texinfo.nix
@@ -0,0 +1,26 @@
+# This file was generated and will be overwritten by ./generate.sh
+
+{
+  stdenv,
+  fetchurl,
+  lib,
+}:
+
+stdenv.mkDerivation {
+  pname = "python315-docs-texinfo";
+  version = "3.15.0";
+
+  src = fetchurl {
+    url = "https://www.python.org/ftp/python/doc/3.15.0/python-3.15.0-docs-texinfo.tar.bz2";
+    sha256 = "sha256-i29rSfsJphTqhk1c4gNg75mYhyZOoUgCJ46KOMS8m3U=";
+  };
+  installPhase = ''
+    mkdir -p $out/share/info
+    cp ./python.info $out/share/info
+  '';
+  meta = {
+    maintainers = with lib.maintainers; [
+      panicgh
+    ];
+  };
+}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.15-text.nix b/pkgs/development/interpreters/python/cpython/docs/3.15-text.nix
new file mode 100644
index 000000000000..42126888f367
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/docs/3.15-text.nix
@@ -0,0 +1,26 @@
+# This file was generated and will be overwritten by ./generate.sh
+
+{
+  stdenv,
+  fetchurl,
+  lib,
+}:
+
+stdenv.mkDerivation {
+  pname = "python315-docs-text";
+  version = "3.15.0";
+
+  src = fetchurl {
+    url = "https://www.python.org/ftp/python/doc/3.15.0/python-3.15.0-docs-text.tar.bz2";
+    sha256 = "sha256-sr6guluV3vr7VXq4QKQn/xntrGaJZFzfI27G1ubSAPY=";
+  };
+  installPhase = ''
+    mkdir -p $out/share/doc/python315
+    cp -R ./ $out/share/doc/python315/text
+  '';
+  meta = {
+    maintainers = with lib.maintainers; [
+      panicgh
+    ];
+  };
+}
diff --git a/pkgs/development/interpreters/python/cpython/docs/default.nix b/pkgs/development/interpreters/python/cpython/docs/default.nix
index d7dc107f75db..bfd38e9b73b2 100644
--- a/pkgs/development/interpreters/python/cpython/docs/default.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/default.nix
@@ -8,19 +8,19 @@ let
   pythonDocs = {
     html = {
       recurseForDerivations = true;
-      python314 = import ./3.14-html.nix {
+      python315 = import ./3.15-html.nix {
         inherit stdenv fetchurl lib;
       };
     };
     text = {
       recurseForDerivations = true;
-      python314 = import ./3.14-text.nix {
+      python315 = import ./3.15-text.nix {
         inherit stdenv fetchurl lib;
       };
     };
     texinfo = {
       recurseForDerivations = true;
-      python314 = import ./3.14-texinfo.nix {
+      python315 = import ./3.15-texinfo.nix {
         inherit stdenv fetchurl lib;
       };
     };
