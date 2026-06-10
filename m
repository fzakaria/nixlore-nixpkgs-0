From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.manuel: migrate to pyproject
Date: Wed, 10 Jun 2026 19:27:07 +0000
Message-ID: <530486.patch.bccb7873c194@nixpkgs.nixlore.dev>
In-Reply-To: <530486@nixpkgs.nixlore.dev>
References: <530486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530486/commits/bccb7873c194170acb97d13f450bc946ab14e1ac
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/manuel/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/manuel/default.nix b/pkgs/development/python-modules/manuel/default.nix
index 0a6a763cbc23..922257047ec9 100644
--- a/pkgs/development/python-modules/manuel/default.nix
+++ b/pkgs/development/python-modules/manuel/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   fetchpatch,
   python,
+  setuptools,
   six,
   zope-testing,
 }:
@@ -11,7 +12,7 @@
 buildPythonPackage (finalAttrs: {
   pname = "manuel";
   version = "1.13.0";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -30,7 +31,10 @@ buildPythonPackage (finalAttrs: {
     })
   ];
 
-  propagatedBuildInputs = [ six ];
+  build-system = [ setuptools ];
+
+  dependencies = [ six ];
+
   nativeCheckInputs = [ zope-testing ];
 
   meta = {
