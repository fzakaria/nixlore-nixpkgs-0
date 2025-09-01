From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] catt: Modernize
Date: Mon, 01 Sep 2025 23:52:00 +0000
Message-ID: <439376.patch.7c73e4911db0@nixpkgs.nixlore.dev>
In-Reply-To: <439376@nixpkgs.nixlore.dev>
References: <439376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439376/commits/7c73e4911db04d1446684bfe9677d387feddb5cb
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catt/package.nix | 66 ++++++++++++++++----------------
 1 file changed, 34 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/ca/catt/package.nix b/pkgs/by-name/ca/catt/package.nix
index 433b60f53a36..d5e80240ffa1 100644
--- a/pkgs/by-name/ca/catt/package.nix
+++ b/pkgs/by-name/ca/catt/package.nix
@@ -2,32 +2,34 @@
   lib,
   fetchPypi,
   fetchpatch,
-  python3,
+  python3Packages,
 }:
-
 let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      pychromecast = super.pychromecast.overridePythonAttrs (_: rec {
-        version = "13.1.0";
-
-        src = fetchPypi {
-          pname = "PyChromecast";
+  pythonPackages = python3Packages.overrideScope (
+    _: prev: {
+      pychromecast = prev.pychromecast.overridePythonAttrs (
+        let
+          version = "13.1.0";
+        in
+        {
           inherit version;
-          hash = "sha256-COYai1S9IRnTyasewBNtPYVjqpfgo7V4QViLm+YMJnY=";
-        };
 
-        postPatch = "";
-      });
-    };
-  };
-in
+          src = fetchPypi {
+            pname = "PyChromecast";
+            inherit version;
+            hash = "sha256-COYai1S9IRnTyasewBNtPYVjqpfgo7V4QViLm+YMJnY=";
+          };
 
-python.pkgs.buildPythonApplication rec {
+          postPatch = "";
+        }
+      );
+    }
+  );
+in
+pythonPackages.buildPythonApplication rec {
   pname = "catt";
   version = "0.12.11";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -42,17 +44,17 @@ python.pkgs.buildPythonApplication rec {
     })
   ];
 
-  nativeBuildInputs = with python.pkgs; [
-    poetry-core
+  build-system = [
+    pythonPackages.poetry-core
   ];
 
-  propagatedBuildInputs = with python.pkgs; [
-    click
-    ifaddr
-    pychromecast
-    protobuf
-    requests
-    yt-dlp
+  dependencies = [
+    pythonPackages.click
+    pythonPackages.ifaddr
+    pythonPackages.pychromecast
+    pythonPackages.protobuf
+    pythonPackages.requests
+    pythonPackages.yt-dlp
   ];
 
   doCheck = false; # attempts to access various URLs
@@ -61,11 +63,11 @@ python.pkgs.buildPythonApplication rec {
     "catt"
   ];
 
-  meta = with lib; {
-    description = "Tool to send media from online sources to Chromecast devices";
+  meta = {
+    description = "Send media from online sources to Chromecast devices";
     homepage = "https://github.com/skorokithakis/catt";
-    license = licenses.bsd2;
-    maintainers = [ ];
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.RossSmyth ];
     mainProgram = "catt";
   };
 }
