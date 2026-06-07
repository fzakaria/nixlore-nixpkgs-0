From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ci-info: migrate to pyproject
Date: Sun, 07 Jun 2026 14:27:00 +0000
Message-ID: <529151.patch.1c40dca403b8@nixpkgs.nixlore.dev>
In-Reply-To: <529151@nixpkgs.nixlore.dev>
References: <529151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529151/commits/1c40dca403b81d15f2a1623635f774fb8c32a59b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ci-info/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ci-info/default.nix b/pkgs/development/python-modules/ci-info/default.nix
index 32b08f75003d..7bb55383e907 100644
--- a/pkgs/development/python-modules/ci-info/default.nix
+++ b/pkgs/development/python-modules/ci-info/default.nix
@@ -2,14 +2,17 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   pytest,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   version = "0.3.0";
-  format = "setuptools";
   pname = "ci-info";
+  pyproject = true;
+
+  build-system = [ setuptools ];
 
   src = fetchPypi {
     inherit pname version;
