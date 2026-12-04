From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python3Packages.dnspython: 2.9.0 -> 2.9.2
Date: Fri, 04 Dec 2026 11:44:51 +0000
Message-ID: <597473.patch.46559936053b@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/46559936053b3a81e04792f2ebeba052011051d2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114451.PTuNZbqnhEiMCV2_j5tHuENWJMwg_X0FSHBBA1K6nzs@z>

Changelog: https://dnspython.readthedocs.io/en/stable/whatsnew.html#id1
Diff: https://github.com/rthalley/dnspython/compare/v2.9.0...v2.9.2

Fixes: CVE-2026-128089

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
(cherry picked from commit 8fb7b3eace110935c3d762ec91ccd9c3bca5f069)
---
 .../python-modules/dnspython/default.nix           | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
index a14fa6fc7f25..bb314651e809 100644
--- a/pkgs/development/python-modules/dnspython/default.nix
+++ b/pkgs/development/python-modules/dnspython/default.nix
@@ -3,7 +3,7 @@
   aioquic,
   buildPythonPackage,
   cryptography,
-  fetchPypi,
+  fetchFromGitHub,
   h2,
   httpcore,
   httpx2,
@@ -15,12 +15,14 @@
 
 buildPythonPackage rec {
   pname = "dnspython";
-  version = "2.9.0";
+  version = "2.9.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-tE3GsY8HqLHFZnahn7/bUglBWwRqnOzihrqvqH/z9/E=";
+  src = fetchFromGitHub {
+    owner = "rthalley";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-S5hVsKS3k9O9CIznNq6mFrsc94ypKwxHG+9kE+vCl7Y=";
   };
 
   build-system = [ uv-build ];
@@ -49,7 +51,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.9.21,<0.13.0' "uv_build"
+      --replace-fail 'uv_build>=0.9.21,<0.14.0' "uv_build"
   '';
 
   # disable network on all builds (including darwin)
