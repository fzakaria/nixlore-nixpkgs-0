From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bbot: 2.7.2 -> 2.8.6
Date: Mon, 20 Jul 2026 14:59:52 +0000
Message-ID: <543876.patch.a6be8090117f@nixpkgs.nixlore.dev>
In-Reply-To: <543876@nixpkgs.nixlore.dev>
References: <543876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543876/commits/a6be8090117f1c8fbc96e8e0f4a64981691ef837
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a9d9c01257a5ca39d233a859de2e615c409fbf1c)
---
 pkgs/by-name/bb/bbot/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bb/bbot/package.nix b/pkgs/by-name/bb/bbot/package.nix
index 5359e79cbf97..86132aedd05e 100644
--- a/pkgs/by-name/bb/bbot/package.nix
+++ b/pkgs/by-name/bb/bbot/package.nix
@@ -6,20 +6,25 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "bbot";
-  version = "2.7.2";
+  version = "2.8.6";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-vpKezG1nJVxQE4Qijf8feeRFD4hjy98HznVDXL+MBkE=";
+    hash = "sha256-u8F995BD1l6nPWYckMIYSgErSO3fBcU2IyBFU1WZjF8=";
   };
 
   pythonRelaxDeps = [
     "dnspython"
+    "idna"
+    "lxml"
     "radixtarget"
     "regex"
     "tabulate"
     "websockets"
+    "yara-python"
+    "pyjwt"
+    "cloudcheck"
   ];
 
   build-system = with python3.pkgs; [
@@ -60,7 +65,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     xmltojson
     xxhash
     yara-python
-
+    starlette
+    tornado
   ];
 
   # Project has no tests
