From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] frescobaldi: 3.3.0 -> 4.0.4
Date: Thu, 05 Feb 2026 12:58:36 +0000
Message-ID: <487224.patch.0414f1a58d13@nixpkgs.nixlore.dev>
In-Reply-To: <487224@nixpkgs.nixlore.dev>
References: <487224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487224/commits/0414f1a58d136b880b0e595e8f7f859d3c126d1e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes update to qt6
---
 pkgs/by-name/fr/frescobaldi/package.nix | 29 ++++++++++++-------------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/fr/frescobaldi/package.nix b/pkgs/by-name/fr/frescobaldi/package.nix
index 53548207c462..4f8cbd308c0a 100644
--- a/pkgs/by-name/fr/frescobaldi/package.nix
+++ b/pkgs/by-name/fr/frescobaldi/package.nix
@@ -4,38 +4,37 @@
   fetchFromGitHub,
   python3Packages,
   lilypond,
+  qt6,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "frescobaldi";
-  version = "3.3.0";
-  format = "setuptools";
+  version = "4.0.4";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wbsoft";
     repo = "frescobaldi";
     tag = "v${version}";
-    sha256 = "sha256-Q6ruthNcpjLlYydUetkuTECiCIzu055bw40O8BPGq/A=";
+    hash = "sha256-J0QC+VwNdA24vAW5Fx+cz5IFajkB8GmR4Rae0Q+2zw8=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     qpageview
     lilypond
-    pygame
+    pygame-ce
+    pyqt6-sip
     python-ly
-    sip4
-    pyqt5
-    poppler-qt5
-    pyqtwebengine
+    pyqt6
+    pyqt6-webengine
   ];
 
-  nativeBuildInputs = [ python3Packages.pyqtwebengine.wrapQtAppsHook ];
+  buildInputs = [ qt6.qtbase ];
+  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
 
-  # Needed because source is fetched from git
-  preBuild = ''
-    make -C i18n
-    make -C linux
-  '';
+  build-system = with python3Packages; [
+    hatchling
+  ];
 
   # no tests in shipped with upstream
   doCheck = false;
