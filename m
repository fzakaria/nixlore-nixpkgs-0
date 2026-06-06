From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.baron: modernize
Date: Sat, 06 Jun 2026 03:12:08 +0000
Message-ID: <528649.patch.d4a21f6c0a7d@nixpkgs.nixlore.dev>
In-Reply-To: <528649@nixpkgs.nixlore.dev>
References: <528649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528649/commits/d4a21f6c0a7d75746b71680bbe61ad803aebe7b9
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/baron/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/baron/default.nix b/pkgs/development/python-modules/baron/default.nix
index 344c7624a008..36421a2d87a5 100644
--- a/pkgs/development/python-modules/baron/default.nix
+++ b/pkgs/development/python-modules/baron/default.nix
@@ -13,9 +13,11 @@ buildPythonPackage (finalAttrs: {
   version = "0.10.1";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    sha256 = "af822ad44d4eb425c8516df4239ac4fdba9fdb398ef77e4924cd7c9b4045bc2f";
+    hash = "sha256-r4Iq1E1OtCXIUW30I5rE/bqf2zmO935JJM18m0BFvC8=";
   };
 
   build-system = [ setuptools ];
@@ -26,6 +28,8 @@ buildPythonPackage (finalAttrs: {
 
   doCheck = isPy3k;
 
+  pythonImportsCheck = [ "baron" ];
+
   meta = {
     homepage = "https://github.com/PyCQA/baron";
     description = "Abstraction on top of baron, a FST for python to make writing refactoring code a realistic task";
