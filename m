From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.slh-dsa: fix build
Date: Thu, 19 Mar 2026 21:58:30 +0000
Message-ID: <501442.patch.55c445499407@nixpkgs.nixlore.dev>
In-Reply-To: <501442@nixpkgs.nixlore.dev>
References: <501442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501442/commits/55c4454994078b5eccdd6230e483cfc6118de2b0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slh-dsa/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/slh-dsa/default.nix b/pkgs/development/python-modules/slh-dsa/default.nix
index e6da84504c60..37fdd6ff9bf5 100644
--- a/pkgs/development/python-modules/slh-dsa/default.nix
+++ b/pkgs/development/python-modules/slh-dsa/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pdm-backend,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -16,7 +16,12 @@ buildPythonPackage rec {
     hash = "sha256-p4eWMVayOFiEjFtlnsmmtH6HMfcIeYIpgdfjuB4mmAY=";
   };
 
-  build-system = [ pdm-backend ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"mypy>=1.10.1",' ""
+  '';
+
+  build-system = [ setuptools ];
 
   pythonImportsCheck = [ "slhdsa" ];
 
