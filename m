From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python313Packages.tkinter: enable tests by default
Date: Thu, 11 Sep 2025 20:52:17 +0000
Message-ID: <442184.patch.0ff96eca9b5e@nixpkgs.nixlore.dev>
In-Reply-To: <442184@nixpkgs.nixlore.dev>
References: <442184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442184/commits/0ff96eca9b5e0a70e4c7b2ea3d8788605ddd3285
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tkinter/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
index afc6d765a498..548c36625c4d 100644
--- a/pkgs/development/python-modules/tkinter/default.nix
+++ b/pkgs/development/python-modules/tkinter/default.nix
@@ -8,7 +8,6 @@
   tcl,
   tclPackages,
   tk,
-  tkinter,
   xvfb-run,
 }:
 
@@ -64,8 +63,6 @@ buildPythonPackage {
     ];
   };
 
-  doCheck = false;
-
   nativeCheckInputs = [ xvfb-run ];
 
   preCheck = ''
@@ -81,8 +78,6 @@ buildPythonPackage {
     runHook postCheck
   '';
 
-  passthru.tests.unittests = tkinter.overridePythonAttrs { doCheck = true; };
-
   pythonImportsCheck = [ "tkinter" ];
 
   meta = {
