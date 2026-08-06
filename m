From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sslib: migrate to pyproject
Date: Thu, 06 Aug 2026 15:37:43 +0000
Message-ID: <549912.patch.508df9990dd1@nixpkgs.nixlore.dev>
In-Reply-To: <549912@nixpkgs.nixlore.dev>
References: <549912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549912/commits/508df9990dd16512826489f87ca09d34b6e17ad4
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sslib/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sslib/default.nix b/pkgs/development/python-modules/sslib/default.nix
index 59697b0d1987..0b0740a0a6d5 100644
--- a/pkgs/development/python-modules/sslib/default.nix
+++ b/pkgs/development/python-modules/sslib/default.nix
@@ -2,13 +2,14 @@
   lib,
   fetchPypi,
   buildPythonPackage,
+  setuptools,
   isPy3k,
 }:
 
 buildPythonPackage rec {
   pname = "sslib";
   version = "0.2.0";
-  format = "setuptools";
+  pyproject = true;
   disabled = !isPy3k;
 
   src = fetchPypi {
@@ -16,6 +17,8 @@ buildPythonPackage rec {
     sha256 = "0b5zrjkvx4klmv57pzhcmvbkdlyn745mn02k7hp811hvjrhbz417";
   };
 
+  build-system = [ setuptools ];
+
   # No tests available
   doCheck = false;
 
