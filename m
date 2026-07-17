From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cmdline: modernize
Date: Fri, 17 Jul 2026 09:41:05 +0000
Message-ID: <542886.patch.501995e9fe93@nixpkgs.nixlore.dev>
In-Reply-To: <542886@nixpkgs.nixlore.dev>
References: <542886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542886/commits/501995e9fe930934bde0d9522403f0df047e441c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmdline/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cmdline/default.nix b/pkgs/development/python-modules/cmdline/default.nix
index faa77c8a4e0d..797bb24169f4 100644
--- a/pkgs/development/python-modules/cmdline/default.nix
+++ b/pkgs/development/python-modules/cmdline/default.nix
@@ -6,14 +6,16 @@
   pyyaml,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cmdline";
   version = "0.2.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "7cf6af53549892b2218c2f56a199dff54a733be5c5515c0fd626812070b0a86a";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-fPavU1SYkrIhjC9WoZnf9UpzO+XFUVwP1iaBIHCwqGo=";
   };
 
   build-system = [ setuptools ];
@@ -22,9 +24,11 @@ buildPythonPackage rec {
   doCheck = false;
   dependencies = [ pyyaml ];
 
+  pythonImportsCheck = [ "cmdline" ];
+
   meta = {
     description = "Utilities for consistent command line tools";
     homepage = "https://github.com/rca/cmdline";
     license = lib.licenses.asl20;
   };
-}
+})
