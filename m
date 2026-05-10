From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.johnnycanencrypt: 0.16.0 -> 0.18.0
Date: Sun, 10 May 2026 14:49:27 +0000
Message-ID: <518716.patch.1cacde8c99d7@nixpkgs.nixlore.dev>
In-Reply-To: <518716@nixpkgs.nixlore.dev>
References: <518716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518716/commits/1cacde8c99d7c172f18107d0e1de581479cdb4a4
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/johnnycanencrypt/default.nix      | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/johnnycanencrypt/default.nix b/pkgs/development/python-modules/johnnycanencrypt/default.nix
index 8391335dc0b7..17348ed902ac 100644
--- a/pkgs/development/python-modules/johnnycanencrypt/default.nix
+++ b/pkgs/development/python-modules/johnnycanencrypt/default.nix
@@ -10,24 +10,25 @@
   pkg-config,
   pytestCheckHook,
   rustPlatform,
+  tzdata,
   vcrpy,
 }:
 
 buildPythonPackage rec {
   pname = "johnnycanencrypt";
-  version = "0.16.0";
+  version = "0.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kushaldas";
     repo = "johnnycanencrypt";
     tag = "v${version}";
-    hash = "sha256-9T8B6zG3zMOBMX9C+u34MGBAgQ8YR44CW2BTdO1CciI=";
+    hash = "sha256-qpta6D5aslUwuJ0+voYrHFIDetlsUB6PkScrtl/plVs=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-V1z16GKaSQVjp+stWir7kAO2wsnOYPdhKi4KzIKmKx8=";
+    hash = "sha256-EzHbV/IBbGjoKFIbXSo2dlf+DU7ZXV16bVR93Sq0lis=";
   };
 
   build-system = with rustPlatform; [
@@ -53,7 +54,10 @@ buildPythonPackage rec {
     libiconv
   ];
 
-  dependencies = [ httpx ];
+  dependencies = [
+    httpx
+    tzdata
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
