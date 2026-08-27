From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.netmap: migrate to pyproject
Date: Thu, 27 Aug 2026 20:37:29 +0000
Message-ID: <557160.patch.9dbd6c33bd5d@nixpkgs.nixlore.dev>
In-Reply-To: <557160@nixpkgs.nixlore.dev>
References: <557160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557160/commits/9dbd6c33bd5d540310fd5a7d903560265165f5bc
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/netmap/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/netmap/default.nix b/pkgs/development/python-modules/netmap/default.nix
index 2867961c7609..55eac0824962 100644
--- a/pkgs/development/python-modules/netmap/default.nix
+++ b/pkgs/development/python-modules/netmap/default.nix
@@ -5,12 +5,13 @@
   replaceVars,
   nmap,
   python,
+  setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "netmap";
   version = "0.7.0.2";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -21,6 +22,10 @@ buildPythonPackage (finalAttrs: {
     sha256 = "1a44zz9zsxy48ahlpjjrddpyfi7cnfknicfcp35hi588qm430mag";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   patches = [
     (replaceVars ./nmap-path.patch {
       nmap = "${lib.getBin nmap}/bin/nmap";
