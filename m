From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] soci: migrate to `pkgs/by-name`
Date: Sat, 20 Sep 2025 11:26:06 +0000
Message-ID: <444603.patch.d8e887f77252@nixpkgs.nixlore.dev>
In-Reply-To: <444603@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603/commits/d8e887f7725282d660c26eede4bff43cdd230c02
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soci/package.nix            | 43 +++++++++++++++++++++
 pkgs/development/libraries/soci/default.nix | 43 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 43 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/so/soci/package.nix
 delete mode 100644 pkgs/development/libraries/soci/default.nix

diff --git a/pkgs/by-name/so/soci/package.nix b/pkgs/by-name/so/soci/package.nix
new file mode 100644
index 000000000000..258dfd705414
--- /dev/null
+++ b/pkgs/by-name/so/soci/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  boost,
+  libpq,
+  sqlite,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "soci";
+  version = "4.1.2";
+
+  src = fetchFromGitHub {
+    owner = "SOCI";
+    repo = "soci";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vdvvqPTODC0AMDLZa2pOy5/qkZ1IuJ0PEDTN6oMJAqg=";
+  };
+
+  # Do not build static libraries
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "11")
+    (lib.cmakeBool "SOCI_STATIC" false)
+    (lib.cmakeBool "SOCI_TESTS" false)
+  ];
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    sqlite
+    libpq
+    boost
+  ];
+
+  meta = {
+    description = "Database access library for C++";
+    homepage = "https://soci.sourceforge.net/";
+    license = lib.licenses.boost;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ jluttine ];
+  };
+})
diff --git a/pkgs/development/libraries/soci/default.nix b/pkgs/development/libraries/soci/default.nix
deleted file mode 100644
index 258dfd705414..000000000000
--- a/pkgs/development/libraries/soci/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  boost,
-  libpq,
-  sqlite,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "soci";
-  version = "4.1.2";
-
-  src = fetchFromGitHub {
-    owner = "SOCI";
-    repo = "soci";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-vdvvqPTODC0AMDLZa2pOy5/qkZ1IuJ0PEDTN6oMJAqg=";
-  };
-
-  # Do not build static libraries
-  cmakeFlags = [
-    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "11")
-    (lib.cmakeBool "SOCI_STATIC" false)
-    (lib.cmakeBool "SOCI_TESTS" false)
-  ];
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    sqlite
-    libpq
-    boost
-  ];
-
-  meta = {
-    description = "Database access library for C++";
-    homepage = "https://soci.sourceforge.net/";
-    license = lib.licenses.boost;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ jluttine ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 798adf664c28..0b6db533ca28 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12541,8 +12541,6 @@ with pkgs;
 
   super-slicer-latest = super-slicer.latest;
 
-  soci = callPackage ../development/libraries/soci { };
-
   socialscan = with python3.pkgs; toPythonApplication socialscan;
 
   sonic-lineup = libsForQt5.callPackage ../applications/audio/sonic-lineup { };
