From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] inkcut: update to qt6
Date: Tue, 17 Mar 2026 08:11:50 +0000
Message-ID: <500663.patch.38b61bcbad9e@nixpkgs.nixlore.dev>
In-Reply-To: <500663@nixpkgs.nixlore.dev>
References: <500663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500663/commits/38b61bcbad9ea0a849d2a10bb016f59e43cba9f6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8e120d122cfa51a380a478bb58b8c39764e39b13)
---
 pkgs/by-name/in/inkcut/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/inkcut/package.nix b/pkgs/by-name/in/inkcut/package.nix
index 27b8813fc798..da599352ef6e 100644
--- a/pkgs/by-name/in/inkcut/package.nix
+++ b/pkgs/by-name/in/inkcut/package.nix
@@ -1,10 +1,9 @@
 {
   lib,
-  fetchpatch,
   python3,
   fetchFromGitHub,
-  qt5,
   cups,
+  qt6,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -24,7 +23,9 @@ python3.pkgs.buildPythonApplication rec {
       --replace-fail ", 'lpr', " ", '${cups}/bin/lpr', "
   '';
 
-  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
+
+  buildInputs = [ qt6.qtbase ];
 
   build-system = with python3.pkgs; [ setuptools ];
 
@@ -37,7 +38,7 @@ python3.pkgs.buildPythonApplication rec {
     pyserial
     pycups
     qtconsole
-    pyqt5
+    pyqt6
   ];
 
   # QtApplication.instance() does not work during tests?
