From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/38] asn2quickder: migrate to by-name
Date: Mon, 15 Jun 2026 15:52:49 +0000
Message-ID: <532002.patch.f1411b5382c7@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/f1411b5382c74e315fc92e2116c5152962750a4a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2de2a10ff59087dec2d70131bbbb7eb61e95a721)
---
 pkgs/by-name/as/asn2quickder/package.nix      | 49 +++++++++++++++++++
 .../tools/asn2quickder/default.nix            | 49 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/as/asn2quickder/package.nix
 delete mode 100644 pkgs/development/tools/asn2quickder/default.nix

diff --git a/pkgs/by-name/as/asn2quickder/package.nix b/pkgs/by-name/as/asn2quickder/package.nix
new file mode 100644
index 000000000000..99c6dcee3e9e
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
+  propagatedBuildInputs = with python3Packages; [
+    pyparsing
+    asn1ate
+    six
+    colored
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
index 99c6dcee3e9e..000000000000
--- a/pkgs/development/tools/asn2quickder/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitLab,
-  makeWrapper,
-}:
-
-python3Packages.buildPythonApplication rec {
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
-    python3Packages.cmake
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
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
index 4bbf625febf4..9d88abc9ab02 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5132,8 +5132,6 @@ with pkgs;
 
   apacheKafka = apacheKafka_4_2;
 
-  asn2quickder = callPackage ../development/tools/asn2quickder { };
-
   libastyle = astyle.override { asLibrary = true; };
 
   aws-adfs = with python3Packages; toPythonApplication aws-adfs;
