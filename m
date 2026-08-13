From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typechecks: migrate to pyproject
Date: Thu, 13 Aug 2026 14:49:48 +0000
Message-ID: <552321.patch.4c1eed96978e@nixpkgs.nixlore.dev>
In-Reply-To: <552321@nixpkgs.nixlore.dev>
References: <552321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552321/commits/4c1eed96978e39d6be5f5c116b05502f624d9cc6
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typechecks/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/typechecks/default.nix b/pkgs/development/python-modules/typechecks/default.nix
index 5899598cab52..0361156d611a 100644
--- a/pkgs/development/python-modules/typechecks/default.nix
+++ b/pkgs/development/python-modules/typechecks/default.nix
@@ -2,12 +2,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
+  setuptools,
 }:
 
 buildPythonPackage {
   pname = "typechecks";
   version = "unstable-2023-07-13";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
@@ -18,6 +19,8 @@ buildPythonPackage {
     hash = "sha256-GdmBtkyuzLfpk6oneWgJ5M1bnhGJ5/lSbGliwoAQWZs=";
   };
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "typechecks" ];
 
   meta = {
