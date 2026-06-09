From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.pyxdg: migrate to pyproject
Date: Tue, 09 Jun 2026 11:58:39 +0000
Message-ID: <529901.patch.7c70a1bf5e90@nixpkgs.nixlore.dev>
In-Reply-To: <529901@nixpkgs.nixlore.dev>
References: <529901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529901/commits/7c70a1bf5e90c678183a1f09247919f06f6819a4
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyxdg/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyxdg/default.nix b/pkgs/development/python-modules/pyxdg/default.nix
index db3083a1c93d..7ec07e3fa0ee 100644
--- a/pkgs/development/python-modules/pyxdg/default.nix
+++ b/pkgs/development/python-modules/pyxdg/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchFromGitLab,
+  setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyxdg";
   version = "0.28";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -19,6 +20,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-TrFQzfkXabmfpGYwhxD1UVY1F645KycfSPPrMJFAe+0=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   # Tests failed (errors=4, failures=4) on NixOS
   doCheck = false;
 
