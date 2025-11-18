From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] python3Packages.azure-mgmt-cognitiveservices: 13.7.0 -> 14.1.0
Date: Tue, 18 Nov 2025 09:31:00 +0000
Message-ID: <462838.patch.f727eacbe6a6@nixpkgs.nixlore.dev>
In-Reply-To: <462838@nixpkgs.nixlore.dev>
References: <462838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462838/commits/f727eacbe6a6b41ea86fea9fbfe07d8c19ec02fc
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../azure-mgmt-cognitiveservices/default.nix              | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-cognitiveservices/default.nix b/pkgs/development/python-modules/azure-mgmt-cognitiveservices/default.nix
index 1d0ffe68ac09..79870bd3a1f1 100644
--- a/pkgs/development/python-modules/azure-mgmt-cognitiveservices/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-cognitiveservices/default.nix
@@ -8,24 +8,26 @@
   pythonOlder,
   setuptools,
   typing-extensions,
+  msrest,
 }:
 
 buildPythonPackage rec {
   pname = "azure-mgmt-cognitiveservices";
-  version = "13.7.0";
+  version = "14.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     pname = "azure_mgmt_cognitiveservices";
     inherit version;
-    hash = "sha256-SKWkTBXGdoutI4ARqqyDqAbOuKzhtRuAQ+NbOakWehk=";
+    hash = "sha256-kVGRN00K20Q4Y8IKrqLJ87nVWKhJrCt48VIkkmL9yvg=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
+    msrest
     azure-common
     azure-mgmt-core
     isodate
