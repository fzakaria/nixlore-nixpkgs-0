From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.anyqt: migrate to pyproject
Date: Thu, 04 Jun 2026 12:31:27 +0000
Message-ID: <527956.patch.9a19e5983d25@nixpkgs.nixlore.dev>
In-Reply-To: <527956@nixpkgs.nixlore.dev>
References: <527956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527956/commits/9a19e5983d25c0fb9b698d9de984efc9ba807ffb
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anyqt/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/anyqt/default.nix b/pkgs/development/python-modules/anyqt/default.nix
index 7e6742b432ca..3133829a8ba1 100644
--- a/pkgs/development/python-modules/anyqt/default.nix
+++ b/pkgs/development/python-modules/anyqt/default.nix
@@ -4,13 +4,14 @@
   fetchFromGitHub,
   pyqt5,
   pytestCheckHook,
+  setuptools,
   nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "anyqt";
   version = "0.2.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ales-erjavec";
@@ -19,6 +20,8 @@ buildPythonPackage rec {
     hash = "sha256-iDUgu+x9rnpxpHzO7Rf2rJFXsheivrK7HI3FUbomkTU=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [
     pyqt5
     pytestCheckHook
