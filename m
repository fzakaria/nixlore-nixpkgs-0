From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] python3.pkgs.pymorphy3-dicts-uk: use pyproject attribute
Date: Wed, 22 Oct 2025 08:57:01 +0000
Message-ID: <454488.patch.2589b36ba99d@nixpkgs.nixlore.dev>
In-Reply-To: <454488@nixpkgs.nixlore.dev>
References: <454488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454488/commits/2589b36ba99db937e2e9b2007c456ca72c1fcd5c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymorphy3-dicts-uk/default.nix          | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pymorphy3-dicts-uk/default.nix b/pkgs/development/python-modules/pymorphy3-dicts-uk/default.nix
index 3815a75ad139..0ce1254dfa37 100644
--- a/pkgs/development/python-modules/pymorphy3-dicts-uk/default.nix
+++ b/pkgs/development/python-modules/pymorphy3-dicts-uk/default.nix
@@ -2,6 +2,9 @@
   lib,
   fetchPypi,
   buildPythonPackage,
+
+  # build-system
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -14,6 +17,10 @@ buildPythonPackage rec {
     hash = "sha256-s5RaNBNuGTgGzeZXuicdiKYHYedRN8E9E4qNFCqNEqw=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   # has no tests
   doCheck = false;
 
