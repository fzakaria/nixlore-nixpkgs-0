From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python3Packages.nvdflw-inspect: explicitly add setuptools to build-system
Date: Thu, 26 Mar 2026 20:56:05 +0000
Message-ID: <503851.patch.e961d99daa57@nixpkgs.nixlore.dev>
In-Reply-To: <503851@nixpkgs.nixlore.dev>
References: <503851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503851/commits/e961d99daa5746a35933d4f3fb961997c174e68a
X-GitHub-Login: artur-sannikov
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
