From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.strategies: disable tests
Date: Tue, 04 Aug 2026 21:10:17 +0000
Message-ID: <549295.patch.1f57d01529b7@nixpkgs.nixlore.dev>
In-Reply-To: <549295@nixpkgs.nixlore.dev>
References: <549295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549295/commits/1f57d01529b73e687717a5589d65f5fa25930b81
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/strategies/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/strategies/default.nix b/pkgs/development/python-modules/strategies/default.nix
index 3ee3d5ccf949..ec4fa4785830 100644
--- a/pkgs/development/python-modules/strategies/default.nix
+++ b/pkgs/development/python-modules/strategies/default.nix
@@ -5,7 +5,6 @@
   multipledispatch,
   toolz,
   setuptools,
-  pytest,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -15,10 +14,11 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
   pyproject = true;
 
+  # GitHub upstream do not have proper release tags
   src = fetchPypi {
     pname = "strategies";
     inherit (finalAttrs) version;
-    hash = "sha256-SIxVpdf4h8UpDwMgnhFiL12k51SCbrEjusHMpHPzJAo=";
+    sha256 = "02i4ydrs9k61p8iv2vl2akks8p9gc88rw8031wlwb1zqsyjmb328";
   };
 
   build-system = [ setuptools ];
@@ -27,7 +27,8 @@ buildPythonPackage (finalAttrs: {
     multipledispatch
     toolz
   ];
-  nativeCheckInputs = [ pytest ];
+
+  doCheck = false; # no tests in Pypi archive
 
   meta = {
     description = "Python library for control flow programming";
