From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.gpxpy: use unittestCheckHook
Date: Sat, 08 Aug 2026 17:45:33 +0000
Message-ID: <550539.patch.d8ef6db5df4d@nixpkgs.nixlore.dev>
In-Reply-To: <550539@nixpkgs.nixlore.dev>
References: <550539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550539/commits/d8ef6db5df4d7a03042c14dc5bce8aede6254dda
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gpxpy/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gpxpy/default.nix b/pkgs/development/python-modules/gpxpy/default.nix
index b4b3c2913232..a5a1cd374ae4 100644
--- a/pkgs/development/python-modules/gpxpy/default.nix
+++ b/pkgs/development/python-modules/gpxpy/default.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
-  python,
+  unittestCheckHook,
   lxml,
   setuptools,
 }:
@@ -24,9 +24,7 @@ buildPythonPackage rec {
 
   dependencies = [ lxml ];
 
-  checkPhase = ''
-    ${python.interpreter} -m unittest test
-  '';
+  nativeCheckInputs = [ unittestCheckHook ];
 
   meta = {
     description = "Python GPX (GPS eXchange format) parser";
