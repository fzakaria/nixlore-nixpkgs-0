From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python313Packages.parso: fetch src from GitHub
Date: Tue, 09 Dec 2025 12:30:38 +0000
Message-ID: <469273.patch.f47fdc55fba1@nixpkgs.nixlore.dev>
In-Reply-To: <469273@nixpkgs.nixlore.dev>
References: <469273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469273/commits/f47fdc55fba1059d17223a5ccc5131f3f2aaaa95
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parso/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/parso/default.nix b/pkgs/development/python-modules/parso/default.nix
index 95a61af2700d..12ea14a2a39c 100644
--- a/pkgs/development/python-modules/parso/default.nix
+++ b/pkgs/development/python-modules/parso/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pytestCheckHook,
 }:
 
@@ -10,9 +10,11 @@ buildPythonPackage rec {
   version = "0.8.5";
   format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-A01zVKmgGL3ONS9IsqikUPBenW7oXbhHZOm2vZba/lo=";
+  src = fetchFromGitHub {
+    owner = "davidhalter";
+    repo = "parso";
+    tag = "v${version}";
+    hash = "sha256-faSXCrOkybLr0bboF/8rPV/Humq8s158A3UOpdlYi0I=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
