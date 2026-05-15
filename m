From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urllib3: 2.6.3 -> 2.7.0
Date: Fri, 15 May 2026 22:05:50 +0000
Message-ID: <520639.patch.b5b6128a5792@nixpkgs.nixlore.dev>
In-Reply-To: <520639@nixpkgs.nixlore.dev>
References: <520639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520639/commits/b5b6128a5792c44e3b8fe83af4232eab276fc7a3
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/urllib3/urllib3/blob/2.7.0/CHANGES.rst
(cherry picked from commit b2707b9931ee01770ca698b07fc626ff48ca1187)
---
 pkgs/development/python-modules/urllib3/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
index 047c47c2dcbe..537eb0e9c276 100644
--- a/pkgs/development/python-modules/urllib3/default.nix
+++ b/pkgs/development/python-modules/urllib3/default.nix
@@ -31,12 +31,12 @@
 let
   self = buildPythonPackage rec {
     pname = "urllib3";
-    version = "2.6.3";
+    version = "2.7.0";
     pyproject = true;
 
     src = fetchPypi {
       inherit pname version;
-      hash = "sha256-G2K2iElEpX2+MhUJq5T9TTswcHXgwurpkaxx7hWtOO0=";
+      hash = "sha256-Ix4Ow7Y86xRmfGe+YPLyxApRjLOLA69gq8gT2iZQX0w=";
     };
 
     build-system = [
@@ -44,11 +44,6 @@ let
       hatch-vcs
     ];
 
-    postPatch = ''
-      substituteInPlace pyproject.toml \
-        --replace-fail ', "setuptools-scm>=8,<10"' ""
-    '';
-
     optional-dependencies = {
       brotli = if isPyPy then [ brotlicffi ] else [ brotli ];
       h2 = [ h2 ];
