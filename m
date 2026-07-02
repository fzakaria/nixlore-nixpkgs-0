From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.shutilwhich: migrate to pyproject
Date: Thu, 02 Jul 2026 07:17:56 +0000
Message-ID: <537703.patch.ef9e44eeffb4@nixpkgs.nixlore.dev>
In-Reply-To: <537703@nixpkgs.nixlore.dev>
References: <537703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537703/commits/ef9e44eeffb4cab78f64512dcd034c98087ee867
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shutilwhich/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/shutilwhich/default.nix b/pkgs/development/python-modules/shutilwhich/default.nix
index 329312e135c3..ecaebe4f935b 100644
--- a/pkgs/development/python-modules/shutilwhich/default.nix
+++ b/pkgs/development/python-modules/shutilwhich/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pytest,
 }:
 
 buildPythonPackage rec {
   pname = "shutilwhich";
   version = "1.1.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mbr";
@@ -17,6 +18,8 @@ buildPythonPackage rec {
     sha256 = "05fwcjn86w8wprck04iv1zccfi39skdf0lhwpb4b9gpvklyc9mj0";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytest ];
 
   checkPhase = ''
