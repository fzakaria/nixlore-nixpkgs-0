From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pydy: set updateScript
Date: Sat, 11 Oct 2025 17:29:53 +0000
Message-ID: <451067.patch.318c8d28088b@nixpkgs.nixlore.dev>
In-Reply-To: <451067@nixpkgs.nixlore.dev>
References: <451067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451067/commits/318c8d28088b005e01d6ad0ed32eb50ef8a876b9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pydy/default.nix b/pkgs/development/python-modules/pydy/default.nix
index b4172a855052..f7ee6980978b 100644
--- a/pkgs/development/python-modules/pydy/default.nix
+++ b/pkgs/development/python-modules/pydy/default.nix
@@ -9,6 +9,7 @@
   pytestCheckHook,
   cython,
   fetchpatch2,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -49,6 +50,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pydy" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Python tool kit for multi-body dynamics";
     homepage = "http://pydy.org";
