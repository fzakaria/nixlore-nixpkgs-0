From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.defusedcsv: migrate to pyproject
Date: Sun, 30 Aug 2026 11:51:13 +0000
Message-ID: <557990.patch.0ea578b9072a@nixpkgs.nixlore.dev>
In-Reply-To: <557990@nixpkgs.nixlore.dev>
References: <557990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557990/commits/0ea578b9072ae958c45379bae9f00ecbb651f26b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/defusedcsv/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/defusedcsv/default.nix b/pkgs/development/python-modules/defusedcsv/default.nix
index 7ff077da570c..5332ad49e29e 100644
--- a/pkgs/development/python-modules/defusedcsv/default.nix
+++ b/pkgs/development/python-modules/defusedcsv/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
 
   # tests
   pytestCheckHook,
@@ -10,7 +11,7 @@
 buildPythonPackage rec {
   pname = "defusedcsv";
   version = "3.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "raphaelm";
@@ -19,6 +20,8 @@ buildPythonPackage rec {
     hash = "sha256-OEDZbltnh2tAM58Kk852W0so7oOSv7S+S046MjIOMfY=";
   };
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "defusedcsv.csv" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
