From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyorc: 0.10.0 -> 0.12.0
Date: Mon, 19 Oct 2026 09:37:31 +0000
Message-ID: <575918.patch.b9d21563b83b@nixpkgs.nixlore.dev>
In-Reply-To: <575918@nixpkgs.nixlore.dev>
References: <575918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575918/commits/b9d21563b83bb5a1947eaec655c036ce5def67b6
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/noirello/pyorc/blob/refs/tags/v0.12.0/CHANGELOG.rst
https://github.com/noirello/pyorc/compare/refs/tags/v0.10.0...refs/tags/v0.12.0
---
 pkgs/development/python-modules/pyorc/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyorc/default.nix b/pkgs/development/python-modules/pyorc/default.nix
index 690915665be5..2b3235b07ae9 100644
--- a/pkgs/development/python-modules/pyorc/default.nix
+++ b/pkgs/development/python-modules/pyorc/default.nix
@@ -12,23 +12,16 @@
 
 buildPythonPackage rec {
   pname = "pyorc";
-  version = "0.10.0";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "noirello";
     repo = "pyorc";
     tag = "v${version}";
-    hash = "sha256-2w3Qh6g+Yg+D10kTow9YR6B6FhQ+z2DvgDy5GtYxH4g=";
+    hash = "sha256-3vplqS05MEjCoSxVanqa3lBk6N11jZEkccTDbIZZ8aY=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail \
-        '"pybind11>2.6.0,<3.0"' \
-        '"pybind11>2.6.0"'
-  '';
-
   build-system = [
     pybind11
     setuptools
