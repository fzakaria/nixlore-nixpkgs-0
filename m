From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.frigidaire: enable tests
Date: Fri, 11 Sep 2026 07:54:16 +0000
Message-ID: <562198.patch.3bb6b4f110b7@nixpkgs.nixlore.dev>
In-Reply-To: <562198@nixpkgs.nixlore.dev>
References: <562198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562198/commits/3bb6b4f110b75229f94a47ef9d977eb37d047d59
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/frigidaire/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/frigidaire/default.nix b/pkgs/development/python-modules/frigidaire/default.nix
index 2702d5a2c5e6..c78de2a0f929 100644
--- a/pkgs/development/python-modules/frigidaire/default.nix
+++ b/pkgs/development/python-modules/frigidaire/default.nix
@@ -5,7 +5,9 @@
   chardet,
   fetchFromGitHub,
   idna,
+  pytestCheckHook,
   requests,
+  responses,
   setuptools,
   urllib3,
 }:
@@ -37,8 +39,10 @@ buildPythonPackage (finalAttrs: {
     urllib3
   ];
 
-  # Project has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    responses
+  ];
 
   pythonImportsCheck = [ "frigidaire" ];
 
