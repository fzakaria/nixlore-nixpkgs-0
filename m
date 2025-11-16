From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.airtouch5py: modernize
Date: Sun, 16 Nov 2025 10:59:16 +0000
Message-ID: <462188.patch.6e9592364095@nixpkgs.nixlore.dev>
In-Reply-To: <462188@nixpkgs.nixlore.dev>
References: <462188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462188/commits/6e9592364095ac417cbe41e917a004b77bd0b09f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/airtouch5py/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/airtouch5py/default.nix b/pkgs/development/python-modules/airtouch5py/default.nix
index 63f7394286bb..ab6b3fa3507c 100644
--- a/pkgs/development/python-modules/airtouch5py/default.nix
+++ b/pkgs/development/python-modules/airtouch5py/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
 
   # build-system
@@ -20,8 +19,6 @@ buildPythonPackage rec {
   version = "0.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "danzel";
     repo = "airtouch5py";
@@ -46,7 +43,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "airtouch5py" ];
 
   meta = with lib; {
-    changelog = "https://github.com/danzel/airtouch5py/releases/tag/${version}";
+    changelog = "https://github.com/danzel/airtouch5py/releases/tag/${src.tag}";
     description = "Python client for the airtouch 5";
     homepage = "https://github.com/danzel/airtouch5py";
     license = licenses.asl20;
