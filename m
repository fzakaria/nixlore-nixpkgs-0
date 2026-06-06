From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {mypaint-brushes,mypaint-brushes1}: move to by-name
Date: Sat, 06 Jun 2026 18:55:10 +0000
Message-ID: <528898.patch.2f7fed6ba9c0@nixpkgs.nixlore.dev>
In-Reply-To: <528898@nixpkgs.nixlore.dev>
References: <528898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528898/commits/2f7fed6ba9c0b899c3d058667c7cb4eca86aaf4f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0927e1224de9809aa28fa3a1ef7e91e11f563a2e)
---
 pkgs/by-name/my/mypaint-brushes/package.nix   | 36 +++++++++++++++
 pkgs/by-name/my/mypaint-brushes1/package.nix  | 44 +++++++++++++++++++
 .../libraries/mypaint-brushes/1.0.nix         | 44 -------------------
 .../libraries/mypaint-brushes/default.nix     | 36 ---------------
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 80 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/my/mypaint-brushes/package.nix
 create mode 100644 pkgs/by-name/my/mypaint-brushes1/package.nix
 delete mode 100644 pkgs/development/libraries/mypaint-brushes/1.0.nix
 delete mode 100644 pkgs/development/libraries/mypaint-brushes/default.nix

diff --git a/pkgs/by-name/my/mypaint-brushes/package.nix b/pkgs/by-name/my/mypaint-brushes/package.nix
new file mode 100644
index 000000000000..da7ecb1757e6
--- /dev/null
+++ b/pkgs/by-name/my/mypaint-brushes/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  autoconf,
+  automake,
+  fetchFromGitHub,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mypaint-brushes";
+  version = "2.0.2";
+
+  src = fetchFromGitHub {
+    owner = "mypaint";
+    repo = "mypaint-brushes";
+    rev = "v${version}";
+    sha256 = "0kcqz13vzpy24dhmrx9hbs6s7hqb8y305vciznm15h277sabpmw9";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    pkg-config
+  ];
+
+  preConfigure = "./autogen.sh";
+
+  meta = {
+    homepage = "http://mypaint.org/";
+    description = "Brushes used by MyPaint and other software using libmypaint";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ jtojnar ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/my/mypaint-brushes1/package.nix b/pkgs/by-name/my/mypaint-brushes1/package.nix
new file mode 100644
index 000000000000..f1012afb441d
--- /dev/null
+++ b/pkgs/by-name/my/mypaint-brushes1/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  autoconf,
+  automake,
+  fetchFromGitHub,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mypaint-brushes";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "mypaint";
+    repo = "mypaint-brushes";
+    rev = "v${version}";
+    sha256 = "1c95l1vfz7sbrdlzrbz7h1p6s1k113kyjfd9wfnxlm0p6562cz3j";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    pkg-config
+  ];
+
+  # don't rely on rigid autotools versions, instead preload whatever is in $PATH in the build environment.
+  # mypaint-brushes1 1.3.1 only officially supports autotools up to 1.16,
+  # unstable git versions support up to autotools 1.17.
+  # However, we are now on autotools 1.18, so this would break.
+  preConfigure = ''
+    export AUTOMAKE=automake
+    export ACLOCAL=aclocal
+    ./autogen.sh
+  '';
+
+  meta = {
+    homepage = "http://mypaint.org/";
+    description = "Brushes used by MyPaint and other software using libmypaint";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ jtojnar ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/mypaint-brushes/1.0.nix b/pkgs/development/libraries/mypaint-brushes/1.0.nix
deleted file mode 100644
index f1012afb441d..000000000000
--- a/pkgs/development/libraries/mypaint-brushes/1.0.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  autoconf,
-  automake,
-  fetchFromGitHub,
-  pkg-config,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mypaint-brushes";
-  version = "1.3.1";
-
-  src = fetchFromGitHub {
-    owner = "mypaint";
-    repo = "mypaint-brushes";
-    rev = "v${version}";
-    sha256 = "1c95l1vfz7sbrdlzrbz7h1p6s1k113kyjfd9wfnxlm0p6562cz3j";
-  };
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    pkg-config
-  ];
-
-  # don't rely on rigid autotools versions, instead preload whatever is in $PATH in the build environment.
-  # mypaint-brushes1 1.3.1 only officially supports autotools up to 1.16,
-  # unstable git versions support up to autotools 1.17.
-  # However, we are now on autotools 1.18, so this would break.
-  preConfigure = ''
-    export AUTOMAKE=automake
-    export ACLOCAL=aclocal
-    ./autogen.sh
-  '';
-
-  meta = {
-    homepage = "http://mypaint.org/";
-    description = "Brushes used by MyPaint and other software using libmypaint";
-    license = lib.licenses.cc0;
-    maintainers = with lib.maintainers; [ jtojnar ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/mypaint-brushes/default.nix b/pkgs/development/libraries/mypaint-brushes/default.nix
deleted file mode 100644
index da7ecb1757e6..000000000000
--- a/pkgs/development/libraries/mypaint-brushes/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  autoconf,
-  automake,
-  fetchFromGitHub,
-  pkg-config,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mypaint-brushes";
-  version = "2.0.2";
-
-  src = fetchFromGitHub {
-    owner = "mypaint";
-    repo = "mypaint-brushes";
-    rev = "v${version}";
-    sha256 = "0kcqz13vzpy24dhmrx9hbs6s7hqb8y305vciznm15h277sabpmw9";
-  };
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    pkg-config
-  ];
-
-  preConfigure = "./autogen.sh";
-
-  meta = {
-    homepage = "http://mypaint.org/";
-    description = "Brushes used by MyPaint and other software using libmypaint";
-    license = lib.licenses.cc0;
-    maintainers = with lib.maintainers; [ jtojnar ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 46c45b52ff7f..899abb82fe12 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9682,10 +9682,6 @@ with pkgs;
     enableGL = false;
   };
 
-  mypaint-brushes1 = callPackage ../development/libraries/mypaint-brushes/1.0.nix { };
-
-  mypaint-brushes = callPackage ../development/libraries/mypaint-brushes { };
-
   ncdu_1 = callPackage ../by-name/nc/ncdu/1.nix { };
 
   notmuch = callPackage ../applications/networking/mailreaders/notmuch {
