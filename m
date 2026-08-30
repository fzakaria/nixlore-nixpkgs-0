From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.tlv8: migrate to pyproject
Date: Sun, 30 Aug 2026 13:43:22 +0000
Message-ID: <558035.patch.376dd8996da4@nixpkgs.nixlore.dev>
In-Reply-To: <558035@nixpkgs.nixlore.dev>
References: <558035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558035/commits/376dd8996da4f12e641f65d0e6ecde6b0513d010
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/tlv8/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tlv8/default.nix b/pkgs/development/python-modules/tlv8/default.nix
index 0a42cbed16ff..c75e04f257af 100644
--- a/pkgs/development/python-modules/tlv8/default.nix
+++ b/pkgs/development/python-modules/tlv8/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "tlv8";
   version = "0.10.0";
-  format = "setuptools";
+  pyproject = true;
 
   # pypi does not contain test files
   src = fetchFromGitHub {
@@ -18,6 +19,8 @@ buildPythonPackage rec {
     sha256 = "sha256-G35xMFYasKD3LnGi9q8wBmmFvqgtg0HPdC+y82nxRWA=";
   };
 
+  build-system = [ setuptools ];
+
   checkInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "tlv8" ];
