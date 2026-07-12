From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.types-webencodings: migrate to finalAttrs
Date: Sun, 12 Jul 2026 23:40:22 +0000
Message-ID: <541246.patch.5eed20cf67b9@nixpkgs.nixlore.dev>
In-Reply-To: <541246@nixpkgs.nixlore.dev>
References: <541246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541246/commits/5eed20cf67b999d9218f3810f7807fda105a7981
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-webencodings/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/types-webencodings/default.nix b/pkgs/development/python-modules/types-webencodings/default.nix
index 565c263d5e5b..e8ae2202cfdb 100644
--- a/pkgs/development/python-modules/types-webencodings/default.nix
+++ b/pkgs/development/python-modules/types-webencodings/default.nix
@@ -5,14 +5,14 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "types-webencodings";
   version = "0.5.0.20260408";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_webencodings";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-KMWWYZ82fkPu45PYX2Po0v22h0xlSo1EHDf4r+KcbQ0=";
   };
 
@@ -26,4 +26,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
