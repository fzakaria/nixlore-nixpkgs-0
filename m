From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.librehardwaremonitor-api: 1.5.0 -> 1.7.2
Date: Thu, 01 Jan 2026 12:59:50 +0000
Message-ID: <475895.patch.ce7c4ea11af0@nixpkgs.nixlore.dev>
In-Reply-To: <475895@nixpkgs.nixlore.dev>
References: <475895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475895/commits/ce7c4ea11af0f896811201fb274c83bdad9ccd56
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../librehardwaremonitor-api/default.nix               | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/librehardwaremonitor-api/default.nix b/pkgs/development/python-modules/librehardwaremonitor-api/default.nix
index fb3e23ac8e7d..dd59afba0907 100644
--- a/pkgs/development/python-modules/librehardwaremonitor-api/default.nix
+++ b/pkgs/development/python-modules/librehardwaremonitor-api/default.nix
@@ -2,24 +2,26 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
+  hatchling,
   lib,
   pytestCheckHook,
-  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "librehardwaremonitor-api";
-  version = "1.5.0";
+  version = "1.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Sab44";
     repo = "librehardwaremonitor-api";
     tag = "v${version}";
-    hash = "sha256-LWh0kZp+8OUfBohQMLFXI/kkHsVuJt99YqwSGeq4EvA=";
+    hash = "sha256-v9+fvoFqLNF9UjqKc65A3wim43dN2int79b28/5N1O8=";
   };
 
-  build-system = [ setuptools ];
+  pythonRemoveDeps = [ "pre-commit" ];
+
+  build-system = [ hatchling ];
 
   dependencies = [
     aiohttp
