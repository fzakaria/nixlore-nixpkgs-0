From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.libsavitar: fix build
Date: Tue, 04 Nov 2025 16:00:05 +0000
Message-ID: <458513.patch.db1c70ed2a78@nixpkgs.nixlore.dev>
In-Reply-To: <458513@nixpkgs.nixlore.dev>
References: <458513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458513/commits/db1c70ed2a789a3e9a4f7eb8db5d6dff29c5c8b0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libsavitar/default.nix        | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libsavitar/default.nix b/pkgs/development/python-modules/libsavitar/default.nix
index a2522c5dc816..2ffd0075f501 100644
--- a/pkgs/development/python-modules/libsavitar/default.nix
+++ b/pkgs/development/python-modules/libsavitar/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   cmake,
   sip4,
+  distutils,
 }:
 
 buildPythonPackage rec {
@@ -22,11 +23,22 @@ buildPythonPackage rec {
 
   postPatch = ''
     sed -i 's#''${Python3_SITEARCH}#${placeholder "out"}/${python.sitePackages}#' cmake/SIPMacros.cmake
+
+    substituteInPlace pugixml/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    sip4
+  ];
+
+  propagatedBuildInputs = [
+    sip4
+    distutils
+  ];
 
-  propagatedBuildInputs = [ sip4 ];
+  strictDeps = true;
 
   disabled = pythonOlder "3.4.0";
 
