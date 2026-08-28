From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyprobeplus: migrate to finalAttrs
Date: Fri, 28 Aug 2026 22:57:51 +0000
Message-ID: <557537.patch.34afc93a5b53@nixpkgs.nixlore.dev>
In-Reply-To: <557537@nixpkgs.nixlore.dev>
References: <557537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557537/commits/34afc93a5b5359e1ac6ba779a04bbab0369849f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pyprobeplus/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyprobeplus/default.nix b/pkgs/development/python-modules/pyprobeplus/default.nix
index 7b512af7d9db..309ccfa44214 100644
--- a/pkgs/development/python-modules/pyprobeplus/default.nix
+++ b/pkgs/development/python-modules/pyprobeplus/default.nix
@@ -7,7 +7,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyprobeplus";
   version = "2.0.0";
   pyproject = true;
@@ -15,13 +15,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pantherale0";
     repo = "pyprobeplus";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-ezBf+ynSz/3r3UXgDOtFwLg6mT8wv+YQ6J55SSVyYUI=";
   };
 
   postPatch = ''
     substituteInPlace pyprobeplus/__init__.py \
-      --replace-fail "1.0.1" "${version}"
+      --replace-fail "1.0.1" "${finalAttrs.version}"
   '';
 
   build-system = [ setuptools ];
@@ -37,10 +37,10 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = {
-    changelog = "https://github.com/pantherale0/pyprobeplus/releases/tag/${src.tag}";
+    changelog = "https://github.com/pantherale0/pyprobeplus/releases/tag/${finalAttrs.src.tag}";
     description = "Generic library to interact with a Probe Plus BLE device";
     homepage = "https://github.com/pantherale0/pyprobeplus";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
