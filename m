From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/43] asn2quickder: migrate to by-name
Date: Mon, 11 May 2026 22:15:52 +0000
Message-ID: <519173.patch.34d57420034c@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/34d57420034cd9208f377ebb191a3d3d7bc12e7e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asn2quickder/package.nix      | 49 +++++++++++++++++
 .../tools/asn2quickder/default.nix            | 54 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 49 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/as/asn2quickder/package.nix
 delete mode 100644 pkgs/development/tools/asn2quickder/default.nix

diff --git a/pkgs/by-name/as/asn2quickder/package.nix b/pkgs/by-name/as/asn2quickder/package.nix
new file mode 100644
index 000000000000..53b066432c53
--- /dev/null
+++ b/pkgs/by-name/as/asn2quickder/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitLab,
+  makeWrapper,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "asn2quickder";
+  version = "1.7.1";
+  format = "setuptools";
+
+  src = fetchFromGitLab {
+    owner = "arpa2";
+    repo = "quick-der";
+    rev = "v${version}";
+    hash = "sha256-f+ph5PL+uWRkswpOLDwZFWjh938wxoJ6xocJZ2WZLEk=";
+  };
+
+  postPatch = ''
+    patchShebangs ./python/scripts/*
+
+    # Unpin pyparsing 3.0.0. Issue resolved in latest version.
+    substituteInPlace setup.py --replace 'pyparsing==3.0.0' 'pyparsing'
+  '';
+
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    python3Packages.cmake
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.pyparsing
+    python3Packages.asn1ate
+    python3Packages.six
+    python3Packages.colored
+  ];
+
+  doCheck = false; # Flaky tests
+
+  meta = {
+    description = "ASN.1 compiler with a backend for Quick DER";
+    homepage = "https://gitlab.com/arpa2/quick-der";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/tools/asn2quickder/default.nix b/pkgs/development/tools/asn2quickder/default.nix
deleted file mode 100644
index 14c5fe339cf7..000000000000
--- a/pkgs/development/tools/asn2quickder/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitLab,
-  makeWrapper,
-  cmake,
-  six,
-  pyparsing,
-  asn1ate,
-  colored,
-}:
-
-buildPythonApplication rec {
-  pname = "asn2quickder";
-  version = "1.7.1";
-  format = "setuptools";
-
-  src = fetchFromGitLab {
-    owner = "arpa2";
-    repo = "quick-der";
-    rev = "v${version}";
-    hash = "sha256-f+ph5PL+uWRkswpOLDwZFWjh938wxoJ6xocJZ2WZLEk=";
-  };
-
-  postPatch = ''
-    patchShebangs ./python/scripts/*
-
-    # Unpin pyparsing 3.0.0. Issue resolved in latest version.
-    substituteInPlace setup.py --replace 'pyparsing==3.0.0' 'pyparsing'
-  '';
-
-  dontUseCmakeConfigure = true;
-
-  nativeBuildInputs = [
-    makeWrapper
-    cmake
-  ];
-
-  propagatedBuildInputs = [
-    pyparsing
-    asn1ate
-    six
-    colored
-  ];
-
-  doCheck = false; # Flaky tests
-
-  meta = {
-    description = "ASN.1 compiler with a backend for Quick DER";
-    homepage = "https://gitlab.com/arpa2/quick-der";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3f65281a290..f666e50e7b40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5183,8 +5183,6 @@ with pkgs;
 
   apacheKafka = apacheKafka_4_2;
 
-  asn2quickder = python3Packages.callPackage ../development/tools/asn2quickder { };
-
   libastyle = astyle.override { asLibrary = true; };
 
   aws-adfs = with python3Packages; toPythonApplication aws-adfs;
