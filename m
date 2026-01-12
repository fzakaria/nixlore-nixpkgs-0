From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/32] fplll{,_20160331}: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:40 +0000
Message-ID: <479415.patch.66781f219f9b@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/66781f219f9b6134806cb8baea7e012974d01c46
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/fp/fplll/package.nix             | 49 +++++++++++++++++++
 pkgs/by-name/fp/fplll_20160331/package.nix    | 39 +++++++++++++++
 pkgs/development/libraries/fplll/20160331.nix | 39 ---------------
 pkgs/development/libraries/fplll/default.nix  | 49 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 5 files changed, 88 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/fp/fplll/package.nix
 create mode 100644 pkgs/by-name/fp/fplll_20160331/package.nix
 delete mode 100644 pkgs/development/libraries/fplll/20160331.nix
 delete mode 100644 pkgs/development/libraries/fplll/default.nix

diff --git a/pkgs/by-name/fp/fplll/package.nix b/pkgs/by-name/fp/fplll/package.nix
new file mode 100644
index 000000000000..1b50e0744532
--- /dev/null
+++ b/pkgs/by-name/fp/fplll/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  gettext,
+  autoreconfHook,
+  gmp,
+  mpfr,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fplll";
+  version = "5.5.0";
+
+  src = fetchFromGitHub {
+    owner = "fplll";
+    repo = "fplll";
+    rev = version;
+    sha256 = "sha256-WvjXaCnUMioSmLlWmLV673mhRjnF+8DU9MqgUmBgaFQ=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    gmp
+    mpfr
+  ];
+
+  meta = {
+    description = "Lattice algorithms using floating-point arithmetic";
+    changelog = [
+      # Some release notes are added to the github tags, though they are not
+      # always complete.
+      "https://github.com/fplll/fplll/releases/tag/${version}"
+      # Releases are announced on this mailing list. Unfortunately it is not
+      # possible to generate a direct link to the most recent announcement, but
+      # this search should find it.
+      "https://groups.google.com/forum/#!searchin/fplll-devel/FPLLL$20${version}"
+    ];
+    license = lib.licenses.lgpl21Plus;
+    teams = [ lib.teams.sage ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/fp/fplll_20160331/package.nix b/pkgs/by-name/fp/fplll_20160331/package.nix
new file mode 100644
index 000000000000..f3560ed20a04
--- /dev/null
+++ b/pkgs/by-name/fp/fplll_20160331/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  automake,
+  libtool,
+  gettext,
+  autoreconfHook,
+  gmp,
+  mpfr,
+}:
+stdenv.mkDerivation {
+  pname = "fplll";
+  version = "20160331";
+  src = fetchFromGitHub {
+    owner = "fplll";
+    repo = "fplll";
+    rev = "11dea26c2f9396ffb7a7191aa371343f1f74c5c3";
+    sha256 = "1clxch9hbr30w6s84m2mprxv58adhg5qw6sa2p3jr1cy4r7r59ib";
+  };
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    gettext
+    autoreconfHook
+  ];
+  buildInputs = [
+    gmp
+    mpfr
+  ];
+  meta = {
+    description = "Lattice algorithms using floating-point arithmetic";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = [ lib.maintainers.raskin ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/fplll/20160331.nix b/pkgs/development/libraries/fplll/20160331.nix
deleted file mode 100644
index f3560ed20a04..000000000000
--- a/pkgs/development/libraries/fplll/20160331.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf,
-  automake,
-  libtool,
-  gettext,
-  autoreconfHook,
-  gmp,
-  mpfr,
-}:
-stdenv.mkDerivation {
-  pname = "fplll";
-  version = "20160331";
-  src = fetchFromGitHub {
-    owner = "fplll";
-    repo = "fplll";
-    rev = "11dea26c2f9396ffb7a7191aa371343f1f74c5c3";
-    sha256 = "1clxch9hbr30w6s84m2mprxv58adhg5qw6sa2p3jr1cy4r7r59ib";
-  };
-  nativeBuildInputs = [
-    autoconf
-    automake
-    libtool
-    gettext
-    autoreconfHook
-  ];
-  buildInputs = [
-    gmp
-    mpfr
-  ];
-  meta = {
-    description = "Lattice algorithms using floating-point arithmetic";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = [ lib.maintainers.raskin ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/fplll/default.nix b/pkgs/development/libraries/fplll/default.nix
deleted file mode 100644
index 1b50e0744532..000000000000
--- a/pkgs/development/libraries/fplll/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  gettext,
-  autoreconfHook,
-  gmp,
-  mpfr,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fplll";
-  version = "5.5.0";
-
-  src = fetchFromGitHub {
-    owner = "fplll";
-    repo = "fplll";
-    rev = version;
-    sha256 = "sha256-WvjXaCnUMioSmLlWmLV673mhRjnF+8DU9MqgUmBgaFQ=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    autoreconfHook
-  ];
-
-  buildInputs = [
-    gmp
-    mpfr
-  ];
-
-  meta = {
-    description = "Lattice algorithms using floating-point arithmetic";
-    changelog = [
-      # Some release notes are added to the github tags, though they are not
-      # always complete.
-      "https://github.com/fplll/fplll/releases/tag/${version}"
-      # Releases are announced on this mailing list. Unfortunately it is not
-      # possible to generate a direct link to the most recent announcement, but
-      # this search should find it.
-      "https://groups.google.com/forum/#!searchin/fplll-devel/FPLLL$20${version}"
-    ];
-    license = lib.licenses.lgpl21Plus;
-    teams = [ lib.teams.sage ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8758b5be9a9..5933d973461f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6768,9 +6768,6 @@ with pkgs;
 
   fmt = fmt_12;
 
-  fplll = callPackage ../development/libraries/fplll { };
-  fplll_20160331 = callPackage ../development/libraries/fplll/20160331.nix { };
-
   freeipa = callPackage ../os-specific/linux/freeipa {
     # NOTE: freeipa and sssd need to be built with the same version of python
     kerberos = krb5.override {
