From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.temperusb: enable tests
Date: Fri, 31 Jul 2026 14:17:53 +0000
Message-ID: <547772.patch.40d5028867a9@nixpkgs.nixlore.dev>
In-Reply-To: <547772@nixpkgs.nixlore.dev>
References: <547772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547772/commits/40d5028867a928087a2aff6269e48c9de16c6ba7
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/temperusb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/temperusb/default.nix b/pkgs/development/python-modules/temperusb/default.nix
index 4e5a898d2153..89bad091ba7f 100644
--- a/pkgs/development/python-modules/temperusb/default.nix
+++ b/pkgs/development/python-modules/temperusb/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   setuptools,
   pyusb,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -20,8 +21,7 @@ buildPythonPackage rec {
 
   dependencies = [ pyusb ];
 
-  # Module has no tests which are shipped and source is not tagged
-  doCheck = false;
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "temperusb" ];
 
