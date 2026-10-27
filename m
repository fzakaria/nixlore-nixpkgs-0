From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.migen: 0.9.2-unstable-2025-10-03 -> 0.10.0
Date: Tue, 27 Oct 2026 14:40:00 +0000
Message-ID: <579678.patch.ab7041986ace@nixpkgs.nixlore.dev>
In-Reply-To: <579678@nixpkgs.nixlore.dev>
References: <579678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579678/commits/ab7041986ace442877289f10805f128f79d12b9a
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

first release in 7 years! :O
---
 .../python-modules/migen/default.nix          | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/migen/default.nix b/pkgs/development/python-modules/migen/default.nix
index 6b797342da91..6295e33d3825 100644
--- a/pkgs/development/python-modules/migen/default.nix
+++ b/pkgs/development/python-modules/migen/default.nix
@@ -1,23 +1,24 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchFromGitea,
   setuptools,
   colorama,
   pytestCheckHook,
   unstableGitUpdater,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "migen";
-  version = "0.9.2-unstable-2025-10-03";
+  version = "0.10.0";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "m-labs";
+  src = fetchFromGitea {
+    domain = "git.m-labs.hk";
+    owner = "M-Labs";
     repo = "migen";
-    rev = "147f003fb7076ac4c7cf76a9a5ce152dc10e0ca6";
-    hash = "sha256-gRAvl5cUvrjq4t7htXsDBt4F8MEbHXFZoS0jbhrEs1I=";
+    tag = finalAttrs.version;
+    hash = "sha256-aVGzcwgcXutB9ZGiyO3v9Dmnayh+wWR9N58reOLXIf0=";
   };
 
   patches = [
@@ -39,6 +40,6 @@ buildPythonPackage {
     description = "Python toolbox for building complex digital hardware";
     homepage = "https://m-labs.hk/migen";
     license = lib.licenses.bsd2;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ evanwporter ];
   };
-}
+})
