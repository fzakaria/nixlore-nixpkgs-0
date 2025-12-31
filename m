From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bce-python-sdk: 0.9.46 -> 0.9.57
Date: Wed, 31 Dec 2025 08:18:54 +0000
Message-ID: <475507.patch.f8ffd8e3e680@nixpkgs.nixlore.dev>
In-Reply-To: <475507@nixpkgs.nixlore.dev>
References: <475507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475507/commits/f8ffd8e3e680fd4b74ac770fcfbe0975c558b7ed
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bce-python-sdk/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bce-python-sdk/default.nix b/pkgs/development/python-modules/bce-python-sdk/default.nix
index f98f4c5cb2d8..0e8fe35e1628 100644
--- a/pkgs/development/python-modules/bce-python-sdk/default.nix
+++ b/pkgs/development/python-modules/bce-python-sdk/default.nix
@@ -7,10 +7,11 @@
   future,
   pycryptodome,
   six,
+  nix-update-script,
 }:
 
 let
-  version = "0.9.46";
+  version = "0.9.57";
 in
 buildPythonPackage {
   pname = "bce-python-sdk";
@@ -22,7 +23,7 @@ buildPythonPackage {
   src = fetchPypi {
     pname = "bce_python_sdk";
     inherit version;
-    hash = "sha256-S/AbIubRcszZSqIB+LxvKpjQ2keEFg53z6z8xxwmhr4=";
+    hash = "sha256-797kmORvaBg/W31BnPgFJLzsLAzWHe+ABdNYtP7PQ4E=";
   };
 
   build-system = [ setuptools ];
@@ -35,6 +36,8 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "baidubce" ];
 
+  passthru.updateScript = nix-update-script { attrPath = "python312Packages.bce-python-sdk"; };
+
   meta = {
     description = "Baidu Cloud Engine SDK for python";
     homepage = "https://github.com/baidubce/bce-sdk-python";
