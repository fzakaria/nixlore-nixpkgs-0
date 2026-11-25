From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.dnspython: 2.9.0 -> 2.9.2
Date: Wed, 25 Nov 2026 06:29:38 +0000
Message-ID: <592855.patch.2fcdcddb9ce8@nixpkgs.nixlore.dev>
In-Reply-To: <592855@nixpkgs.nixlore.dev>
References: <592855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592855/commits/2fcdcddb9ce80f133e4afd37f6bcec2a99784de0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
