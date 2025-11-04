From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.libarcus: fix build
Date: Tue, 04 Nov 2025 16:00:04 +0000
Message-ID: <458513.patch.357258645704@nixpkgs.nixlore.dev>
In-Reply-To: <458513@nixpkgs.nixlore.dev>
References: <458513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458513/commits/357258645704c51753cb48312c8f5fb7bbfd6667
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libarcus/default.nix          | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/libarcus/default.nix b/pkgs/development/python-modules/libarcus/default.nix
index b408fdbb5f48..6188f2c5aaa7 100644
--- a/pkgs/development/python-modules/libarcus/default.nix
+++ b/pkgs/development/python-modules/libarcus/default.nix
@@ -7,6 +7,7 @@
   cmake,
   sip4,
   protobuf,
+  distutils,
 }:
 
 buildPythonPackage rec {
@@ -30,16 +31,25 @@ buildPythonPackage rec {
     })
   ];
 
-  propagatedBuildInputs = [ sip4 ];
-  nativeBuildInputs = [ cmake ];
+  propagatedBuildInputs = [
+    sip4
+    distutils
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    sip4
+  ];
+
   buildInputs = [ protobuf ];
 
+  strictDeps = true;
+
   postPatch = ''
     sed -i 's#''${Python3_SITEARCH}#${placeholder "out"}/${python.sitePackages}#' cmake/SIPMacros.cmake
   '';
 
   meta = with lib; {
-    broken = true;
     description = "Communication library between internal components for Ultimaker software";
     homepage = "https://github.com/Ultimaker/libArcus";
     license = licenses.lgpl3Plus;
