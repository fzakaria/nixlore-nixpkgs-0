From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pygrok: use pytestCheckHook
Date: Sun, 02 Aug 2026 21:59:47 +0000
Message-ID: <548593.patch.e04f1fb3f6d7@nixpkgs.nixlore.dev>
In-Reply-To: <548593@nixpkgs.nixlore.dev>
References: <548593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548593/commits/e04f1fb3f6d746126a50b4b16773f72d534e25fd
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygrok/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pygrok/default.nix b/pkgs/development/python-modules/pygrok/default.nix
index 9216e5f27278..a746a2c1e585 100644
--- a/pkgs/development/python-modules/pygrok/default.nix
+++ b/pkgs/development/python-modules/pygrok/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   regex,
-  pytest,
+  pytestCheckHook,
   setuptools,
 }:
 
@@ -23,10 +23,9 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ regex ];
 
-  nativeCheckInputs = [ pytest ];
-  checkPhase = ''
-    pytest
-  '';
+  pythonImportsCheck = [ "pygrok" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
     maintainers = with lib.maintainers; [ winpat ];
