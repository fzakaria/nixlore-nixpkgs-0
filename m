From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.kajiki: fix build
Date: Sat, 11 Oct 2025 21:14:06 +0000
Message-ID: <451131.patch.b908eb6a0c36@nixpkgs.nixlore.dev>
In-Reply-To: <451131@nixpkgs.nixlore.dev>
References: <451131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451131/commits/b908eb6a0c36bb38c758e2be02623a1b13e8be0b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kajiki/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kajiki/default.nix b/pkgs/development/python-modules/kajiki/default.nix
index e801f49aca4a..e7a0978bb415 100644
--- a/pkgs/development/python-modules/kajiki/default.nix
+++ b/pkgs/development/python-modules/kajiki/default.nix
@@ -6,12 +6,13 @@
   linetable,
   pytestCheckHook,
   pythonOlder,
+  hatchling,
 }:
 
 buildPythonPackage rec {
   pname = "kajiki";
   version = "1.0.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -24,6 +25,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ linetable ];
 
+  build-system = [ hatchling ];
+
   nativeCheckInputs = [
     babel
     pytestCheckHook
