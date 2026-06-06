From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.boa-api: migrate to pyproject
Date: Sat, 06 Jun 2026 15:06:26 +0000
Message-ID: <528829.patch.8b52a252d6ac@nixpkgs.nixlore.dev>
In-Reply-To: <528829@nixpkgs.nixlore.dev>
References: <528829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528829/commits/8b52a252d6ac329e078a7845419905d57e1c7674
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boa-api/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/boa-api/default.nix b/pkgs/development/python-modules/boa-api/default.nix
index c0d9ca20a0b1..ff8aef178e1b 100644
--- a/pkgs/development/python-modules/boa-api/default.nix
+++ b/pkgs/development/python-modules/boa-api/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "boa-api";
   version = "0.1.14";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "boalang";
@@ -16,6 +17,8 @@ buildPythonPackage rec {
     sha256 = "sha256-8tt68NLi5ewSKiHdu3gDawTBPylbDmB4zlUUqa7EQuY=";
   };
 
+  build-system = [ setuptools ];
+
   # upstream has no tests
   doCheck = false;
 
