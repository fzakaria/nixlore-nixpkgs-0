From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/48] python3Packages.pysocks: enable structuredAttrs, use finalAttrs
Date: Mon, 27 Jul 2026 10:42:33 +0000
Message-ID: <546248.patch.799504026db1@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248/commits/799504026db178b941a5c75703702acd1cd4ad29
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysocks/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pysocks/default.nix b/pkgs/development/python-modules/pysocks/default.nix
index 6c521221391c..b6b89ccae574 100644
--- a/pkgs/development/python-modules/pysocks/default.nix
+++ b/pkgs/development/python-modules/pysocks/default.nix
@@ -4,22 +4,24 @@
   fetchPypi,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pysocks";
   version = "1.7.1";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "PySocks";
-    inherit version;
+    inherit (finalAttrs) version;
     sha256 = "184sg65mbmih6ljblfsxcmq5js5l7dj3gpn618w9q5dy3rbh921z";
   };
 
   doCheck = false;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "SOCKS module for Python";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ thoughtpolice ];
   };
-}
+})
