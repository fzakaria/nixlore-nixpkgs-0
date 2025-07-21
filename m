From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.pypiserver: drop superfluous setuptools-git dependency
Date: Mon, 21 Jul 2025 19:20:17 +0000
Message-ID: <427223.patch.fcac4e74de02@nixpkgs.nixlore.dev>
In-Reply-To: <427223@nixpkgs.nixlore.dev>
References: <427223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427223/commits/fcac4e74de023e744810819bc80c82e3a1e8c700
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypiserver/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pypiserver/default.nix b/pkgs/development/python-modules/pypiserver/default.nix
index d6bda6918515..ef39dbe21f80 100644
--- a/pkgs/development/python-modules/pypiserver/default.nix
+++ b/pkgs/development/python-modules/pypiserver/default.nix
@@ -7,12 +7,10 @@
   pip,
   pytestCheckHook,
   pythonOlder,
-  setuptools-git,
   setuptools,
   twine,
   watchdog,
   webtest,
-  wheel,
   build,
   importlib-resources,
 }:
@@ -31,10 +29,13 @@ buildPythonPackage rec {
     hash = "sha256-ODwDYAEAqel31+kR/BE1yBfgOZOtPz3iaCLg/d6jbb4=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail '"setuptools-git>=0.3",' ""
+  '';
+
   build-system = [
     setuptools
-    setuptools-git
-    wheel
   ];
 
   dependencies = [
