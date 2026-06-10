From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.nptyping: migrate to pyproject
Date: Wed, 10 Jun 2026 22:04:54 +0000
Message-ID: <530526.patch.5b4f11ff1671@nixpkgs.nixlore.dev>
In-Reply-To: <530526@nixpkgs.nixlore.dev>
References: <530526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530526/commits/5b4f11ff1671a30eb8138e0656df29ff4b7f8409
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eab8b58d1c04c1227a8972dbc2cee163cc09fc81)
---
 pkgs/development/python-modules/nptyping/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nptyping/default.nix b/pkgs/development/python-modules/nptyping/default.nix
index 1038976a57b1..83a07c808edd 100644
--- a/pkgs/development/python-modules/nptyping/default.nix
+++ b/pkgs/development/python-modules/nptyping/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
+  setuptools,
   beartype,
   invoke,
   numpy,
@@ -13,7 +14,7 @@
 buildPythonPackage (finalAttrs: {
   pname = "nptyping";
   version = "2.5.0";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -28,7 +29,9 @@ buildPythonPackage (finalAttrs: {
     ./numpy-2.0-compat.patch
   ];
 
-  propagatedBuildInputs = [ numpy ];
+  build-system = [ setuptools ];
+
+  dependencies = [ numpy ];
 
   nativeCheckInputs = [
     beartype
