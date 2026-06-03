From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.augeas: migrate to pyproject
Date: Wed, 03 Jun 2026 14:59:52 +0000
Message-ID: <527606.patch.51e463b04620@nixpkgs.nixlore.dev>
In-Reply-To: <527606@nixpkgs.nixlore.dev>
References: <527606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527606/commits/51e463b04620c4f14778b9a67814dd2ed485e987
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/augeas/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/augeas/default.nix b/pkgs/development/python-modules/augeas/default.nix
index fe208bb26a78..bc3345864013 100644
--- a/pkgs/development/python-modules/augeas/default.nix
+++ b/pkgs/development/python-modules/augeas/default.nix
@@ -7,11 +7,12 @@
   augeas,
   cffi,
   pkgs, # for libxml2
+  setuptools,
 }:
 buildPythonPackage rec {
   pname = "augeas";
   version = "1.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hercules-team";
@@ -20,6 +21,8 @@ buildPythonPackage rec {
     hash = "sha256-Lq8ckra3sqN38zo1d5JsEq6U5TtLKRmqysoWNwR9J9A=";
   };
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
@@ -27,7 +30,7 @@ buildPythonPackage rec {
     pkgs.libxml2
   ];
 
-  propagatedBuildInputs = [ cffi ];
+  dependencies = [ cffi ];
 
   nativeCheckInputs = [ unittestCheckHook ];
 
