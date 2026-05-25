From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.verspec: migrate to pyproject
Date: Mon, 25 May 2026 19:33:46 +0000
Message-ID: <524160.patch.903a09b26eeb@nixpkgs.nixlore.dev>
In-Reply-To: <524160@nixpkgs.nixlore.dev>
References: <524160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524160/commits/903a09b26eeb6d4dbe0e08d3c551bae534dbed77
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/verspec/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/verspec/default.nix b/pkgs/development/python-modules/verspec/default.nix
index c3ea44b0c03d..afbf4134a5ec 100644
--- a/pkgs/development/python-modules/verspec/default.nix
+++ b/pkgs/development/python-modules/verspec/default.nix
@@ -4,18 +4,21 @@
   fetchPypi,
   pretend,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "verspec";
   version = "0.1.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-xFBMppeyBWzbS/pxIUYfWg6BgJJVtBwD3aS6gjY3wB4=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [
     pretend
     pytestCheckHook
