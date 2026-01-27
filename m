From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.pykoplenti: 1.4.0 -> 1.5.0
Date: Tue, 27 Jan 2026 10:57:46 +0000
Message-ID: <484349.patch.53e484348ccf@nixpkgs.nixlore.dev>
In-Reply-To: <484349@nixpkgs.nixlore.dev>
References: <484349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484349/commits/53e484348ccfa9db86226cc871ff9595c62ebc1d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/stegm/pykoplenti/releases/tag/v1.5.0
---
 .../python-modules/pykoplenti/default.nix        | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pykoplenti/default.nix b/pkgs/development/python-modules/pykoplenti/default.nix
index 80d6c0069c76..0555af5ec433 100644
--- a/pkgs/development/python-modules/pykoplenti/default.nix
+++ b/pkgs/development/python-modules/pykoplenti/default.nix
@@ -7,28 +7,26 @@
   prompt-toolkit,
   pycryptodome,
   pydantic,
-  setuptools,
+  hatchling,
 }:
 
 buildPythonPackage rec {
   pname = "pykoplenti";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stegm";
     repo = "pykoplenti";
     tag = "v${version}";
-    hash = "sha256-vsqbjNj5x7X0VGbTq+CdZ9rPXVDypBkgaCI6MImloLo=";
+    hash = "sha256-Mwh6QOdsvf32U09ebleEKL7vt3xz8tjiftVVxKL/lO4=";
   };
 
   pythonRelaxDeps = [ "pydantic" ];
 
-  nativeBuildInputs = [
-    setuptools
-  ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     pycryptodome
     pydantic
@@ -48,10 +46,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python REST client API for Kostal Plenticore Inverters";
-    mainProgram = "pykoplenti";
     homepage = "https://github.com/stegm/pykoplenti/";
     changelog = "https://github.com/stegm/pykoplenti/releases/tag/v${version}";
-    license = with lib.licenses; [ asl20 ];
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pykoplenti";
   };
 }
