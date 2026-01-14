From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] python3Packages.manifestoo-core: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 09:28:46 +0000
Message-ID: <479981.patch.811920735d4c@nixpkgs.nixlore.dev>
In-Reply-To: <479981@nixpkgs.nixlore.dev>
References: <479981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479981/commits/811920735d4c2e85e5ec4786c25872933efb7bc4
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/manifestoo-core/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/manifestoo-core/default.nix b/pkgs/development/python-modules/manifestoo-core/default.nix
index e74437bf5405..1235fef6fb30 100644
--- a/pkgs/development/python-modules/manifestoo-core/default.nix
+++ b/pkgs/development/python-modules/manifestoo-core/default.nix
@@ -1,12 +1,9 @@
 {
   buildPythonPackage,
-  typing-extensions,
   fetchPypi,
   lib,
   nix-update-script,
   hatch-vcs,
-  pythonOlder,
-  importlib-resources,
 }:
 
 buildPythonPackage rec {
@@ -22,10 +19,6 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ hatch-vcs ];
 
-  propagatedBuildInputs =
-    lib.optionals (pythonOlder "3.7") [ importlib-resources ]
-    ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ];
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
