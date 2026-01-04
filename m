From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] pyspread: use fixed-point arguments
Date: Sun, 04 Jan 2026 20:57:33 +0000
Message-ID: <476950.patch.65e5270da35a@nixpkgs.nixlore.dev>
In-Reply-To: <476950@nixpkgs.nixlore.dev>
References: <476950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476950/commits/65e5270da35a17c52f92bb497c3c595de361bda7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit db639b411544c73badd81f2c838548b9c492e2f4)
---
 pkgs/by-name/py/pyspread/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/py/pyspread/package.nix b/pkgs/by-name/py/pyspread/package.nix
index 1eef51e14bae..3e19974c4fe4 100644
--- a/pkgs/by-name/py/pyspread/package.nix
+++ b/pkgs/by-name/py/pyspread/package.nix
@@ -8,21 +8,20 @@
 }:
 
 let
-  # get rid of rec
-  pname = "pyspread";
-  version = "2.4";
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-MZlR2Rap5oMRfCmswg9W//FYFkSEki7eyMNhLoGZgJM=";
-  };
   inherit (libsForQt5)
     qtsvg
     wrapQtAppsHook
     ;
 in
-python3.pkgs.buildPythonApplication {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   format = "setuptools";
-  inherit pname version src;
+  pname = "pyspread";
+  version = "2.4";
+  src = fetchPypi {
+    pname = "pyspread";
+    inherit (finalAttrs) version;
+    hash = "sha256-MZlR2Rap5oMRfCmswg9W//FYFkSEki7eyMNhLoGZgJM=";
+  };
 
   nativeBuildInputs = [
     copyDesktopItems
@@ -86,4 +85,4 @@ python3.pkgs.buildPythonApplication {
     mainProgram = "pyspread";
     maintainers = [ ];
   };
-}
+})
