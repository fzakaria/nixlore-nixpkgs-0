From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.xlib: pin setuptools_80
Date: Sun, 17 May 2026 21:11:19 +0000
Message-ID: <521373.patch.720b51f8029f@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373/commits/720b51f8029f4a02f0dc010b3f3d9c5693067e26
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xlib/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/xlib/default.nix b/pkgs/development/python-modules/xlib/default.nix
index 73c1ff3eca83..13c97c7c9bb9 100644
--- a/pkgs/development/python-modules/xlib/default.nix
+++ b/pkgs/development/python-modules/xlib/default.nix
@@ -4,7 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   six,
-  setuptools,
+  setuptools_80,
   setuptools-scm,
   libx11,
   xvfb,
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "0.33";
   pyproject = true;
 
-  build-system = [ setuptools ];
-
   src = fetchFromGitHub {
     owner = "python-xlib";
     repo = "python-xlib";
@@ -28,11 +26,13 @@ buildPythonPackage rec {
     hash = "sha256-u06OWlMIOUzHOVS4hvm72jGgTSXWUqMvEQd8bTpFog0=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    (setuptools-scm.override { setuptools = setuptools_80; })
+  ];
 
   buildInputs = [ libx11 ];
 
-  propagatedBuildInputs = [ six ];
+  dependencies = [ six ];
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
