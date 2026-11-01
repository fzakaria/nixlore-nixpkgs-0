From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dnspython: 2.9.0 -> 2.9.2
Date: Sun, 01 Nov 2026 18:05:13 +0000
Message-ID: <581860.patch.8fb7b3eace11@nixpkgs.nixlore.dev>
In-Reply-To: <581860@nixpkgs.nixlore.dev>
References: <581860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581860/commits/8fb7b3eace110935c3d762ec91ccd9c3bca5f069
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://dnspython.readthedocs.io/en/stable/whatsnew.html#id1
Diff: https://github.com/rthalley/dnspython/compare/v2.9.0...v2.9.2

Fixes: CVE-2026-128089

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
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
