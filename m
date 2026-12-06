From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pem: migrate to finalAttrs
Date: Sun, 06 Dec 2026 22:52:45 +0000
Message-ID: <598494.patch.94014f5e750c@nixpkgs.nixlore.dev>
In-Reply-To: <598494@nixpkgs.nixlore.dev>
References: <598494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598494/commits/94014f5e750cc372afcb9c133d7c2b8dae253910
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pem/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pem/default.nix b/pkgs/development/python-modules/pem/default.nix
index f703c144e497..e56d161d2bb9 100644
--- a/pkgs/development/python-modules/pem/default.nix
+++ b/pkgs/development/python-modules/pem/default.nix
@@ -13,7 +13,7 @@
   twisted,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pem";
   version = "26.1.0";
   pyproject = true;
@@ -21,11 +21,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "hynek";
     repo = "pem";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-SdTfiRVmW2eVwiBdK5/fngws5AyWR2sTuRx7Xxy8Ba0=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     hatchling
     hatch-fancy-pypi-readme
     hatch-vcs
@@ -46,8 +46,8 @@ buildPythonPackage rec {
   meta = {
     description = "Easy PEM file parsing in Python";
     homepage = "https://pem.readthedocs.io/";
-    changelog = "https://github.com/hynek/pem/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/hynek/pem/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nyanotech ];
   };
-}
+})
