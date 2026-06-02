From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cachelib: migrate to pyproject
Date: Tue, 02 Jun 2026 21:59:27 +0000
Message-ID: <527310.patch.418650ba7983@nixpkgs.nixlore.dev>
In-Reply-To: <527310@nixpkgs.nixlore.dev>
References: <527310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527310/commits/418650ba79837ffab27887eb3152e8366cb8c06d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cachelib/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cachelib/default.nix b/pkgs/development/python-modules/cachelib/default.nix
index d2e05fafcea6..c22b3ec849df 100644
--- a/pkgs/development/python-modules/cachelib/default.nix
+++ b/pkgs/development/python-modules/cachelib/default.nix
@@ -4,12 +4,13 @@
   fetchFromGitHub,
   pytest-xprocess,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "cachelib";
   version = "0.13.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pallets";
@@ -18,6 +19,8 @@ buildPythonPackage rec {
     hash = "sha256-8jg+zfdIATvu/GSFvqHl4cNMu+s2IFWC22vPZ7Q3WYI=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [
     pytest-xprocess
     pytestCheckHook
