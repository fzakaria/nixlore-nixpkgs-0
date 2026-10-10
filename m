From: "Kacper Uminski" <kacper@lysator.liu.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codechecker: 6.28.0 -> 6.28.3
Date: Sat, 10 Oct 2026 17:26:00 +0000
Message-ID: <572554.patch.e94bdf7ebda3@nixpkgs.nixlore.dev>
In-Reply-To: <572554@nixpkgs.nixlore.dev>
References: <572554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572554/commits/e94bdf7ebda37ca6a55a491b8bb095a0142059e2
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: master upgraded to 6.29, which is breaking.
---
 pkgs/by-name/co/codechecker/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
index aee6bb16d5bc..0f5cd314a845 100644
--- a/pkgs/by-name/co/codechecker/package.nix
+++ b/pkgs/by-name/co/codechecker/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchpatch,
   fetchPypi,
   makeWrapper,
   python3Packages,
@@ -14,7 +15,7 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "codechecker";
-  version = "6.28.0";
+  version = "6.28.3";
   pyproject = true;
 
   strictDeps = true;
@@ -22,9 +23,17 @@ python3Packages.buildPythonApplication rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-wxV+/hzsk7RrzWTXNz5HyweYdFFI1upNS508QRPCefo=";
+    hash = "sha256-fEAKmvNUHNsa9p2zoHfgoVO+9qGLebvry03PAm3QgTA=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "0001-Change-lxml-stubs-to-types-lxml-4966.patch";
+      url = "https://github.com/Ericsson/codechecker/commit/4d3dbc7e8248c4b1ddaa3885c26521458712de55.patch";
+      hash = "sha256-wWXEzsYaBtP3N+63k6QAkZVHCMM1qhmrUv2QPyM4Xfo=";
+    })
+  ];
+
   build-system = with python3Packages; [
     setuptools
   ];
@@ -44,7 +53,9 @@ python3Packages.buildPythonApplication rec {
     gitpython
     pyyaml
     requests
+    types-lxml
     types-pyyaml
+    types-setuptools
     sarif-tools
     types-psutil
   ];
