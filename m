From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvdflw-inspect: explicitly add setuptools to build-system
Date: Thu, 26 Mar 2026 20:51:28 +0000
Message-ID: <503849.patch.2b55684ca575@nixpkgs.nixlore.dev>
In-Reply-To: <503849@nixpkgs.nixlore.dev>
References: <503849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503849/commits/2b55684ca575c4da312ca2e4f2126450492a97f1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nvdlfw-inspect/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/nvdlfw-inspect/default.nix b/pkgs/development/python-modules/nvdlfw-inspect/default.nix
index ab7f1db22e2f..76aa000c5c67 100644
--- a/pkgs/development/python-modules/nvdlfw-inspect/default.nix
+++ b/pkgs/development/python-modules/nvdlfw-inspect/default.nix
@@ -3,6 +3,9 @@
   buildPythonPackage,
   fetchFromGitHub,
 
+  # build-system
+  setuptools,
+
   # dependencies
   pyyaml,
   torch,
@@ -27,6 +30,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-qLyPzdwIIXHUDeP226w4yo2B1fqOKZ3yeSXrG3pNQyk=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   dependencies = [
     pyyaml
     torch
