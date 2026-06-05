From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.azure-nspkg: modernize
Date: Fri, 05 Jun 2026 12:50:10 +0000
Message-ID: <528398.patch.c0d9f4fe8c4b@nixpkgs.nixlore.dev>
In-Reply-To: <528398@nixpkgs.nixlore.dev>
References: <528398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528398/commits/c0d9f4fe8c4b17b6ad30e261b2f0ab1b6d7bad4a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/azure-nspkg/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/azure-nspkg/default.nix b/pkgs/development/python-modules/azure-nspkg/default.nix
index 0344fbcb3125..09b9893ceaa9 100644
--- a/pkgs/development/python-modules/azure-nspkg/default.nix
+++ b/pkgs/development/python-modules/azure-nspkg/default.nix
@@ -5,15 +5,17 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   version = "3.0.2";
   pyproject = true;
+
+  __structuredAttrs = true;
   pname = "azure-nspkg";
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     extension = "zip";
-    sha256 = "e7d3cea6af63e667d87ba1ca4f8cd7cb4dfca678e4c55fc1cedb320760e39dd0";
+    hash = "sha256-59POpq9j5mfYe6HKT4zXy038pnjkxV/BztsyB2DjndA=";
   };
 
   build-system = [ setuptools ];
@@ -29,4 +31,4 @@ buildPythonPackage rec {
       maxwilson
     ];
   };
-}
+})
