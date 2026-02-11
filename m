From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] cmake-language-server: pin lsprotocol and pygls
Date: Wed, 11 Feb 2026 11:10:05 +0000
Message-ID: <489386.patch.22e7553d66ff@nixpkgs.nixlore.dev>
In-Reply-To: <489386@nixpkgs.nixlore.dev>
References: <489386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489386/commits/22e7553d66ffb0180d6a77cd4cfd466bd658cb0a
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/cm/cmake-language-server/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cm/cmake-language-server/package.nix b/pkgs/by-name/cm/cmake-language-server/package.nix
index c28f5967b5a9..ee5b6fae3d61 100644
--- a/pkgs/by-name/cm/cmake-language-server/package.nix
+++ b/pkgs/by-name/cm/cmake-language-server/package.nix
@@ -11,7 +11,15 @@
   versionCheckHook,
 }:
 
-python3Packages.buildPythonApplication rec {
+let
+  pythonPackages = python3Packages.overrideScope (
+    self: super: {
+      lsprotocol = self.lsprotocol_2023;
+      pygls = self.pygls_1;
+    }
+  );
+in
+pythonPackages.buildPythonApplication rec {
   pname = "cmake-language-server";
   version = "0.1.11";
   pyproject = true;
@@ -31,12 +39,12 @@ python3Packages.buildPythonApplication rec {
         "CALL_TIMEOUT = 10"
   '';
 
-  build-system = with python3Packages; [
+  build-system = with pythonPackages; [
     pdm-backend
   ];
   dontUseCmakeConfigure = true;
 
-  dependencies = with python3Packages; [
+  dependencies = with pythonPackages; [
     pygls
   ];
 
@@ -47,7 +55,7 @@ python3Packages.buildPythonApplication rec {
     cmake-format
     versionCheckHook
   ]
-  ++ (with python3Packages; [
+  ++ (with pythonPackages; [
     pytest-datadir
     pytestCheckHook
   ]);
