From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyjsparser: migrate to pyproject
Date: Tue, 11 Aug 2026 21:58:26 +0000
Message-ID: <551641.patch.1c9a156d9563@nixpkgs.nixlore.dev>
In-Reply-To: <551641@nixpkgs.nixlore.dev>
References: <551641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551641/commits/1c9a156d95632a9d4e7ad87dd1e7ebde8494cb75
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyjsparser/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyjsparser/default.nix b/pkgs/development/python-modules/pyjsparser/default.nix
index 33bc7970b6e8..4eec62e22e78 100644
--- a/pkgs/development/python-modules/pyjsparser/default.nix
+++ b/pkgs/development/python-modules/pyjsparser/default.nix
@@ -3,13 +3,14 @@
   fetchFromGitHub,
   buildPythonPackage,
   pytestCheckHook,
+  setuptools,
 }:
 
 let
   pyjsparser = buildPythonPackage {
     pname = "pyjsparser";
     version = "2.7.1";
-    format = "setuptools";
+    pyproject = true;
 
     src = fetchFromGitHub {
       owner = "PiotrDabkowski";
@@ -18,6 +19,8 @@ let
       hash = "sha256-Hqay9/qsjUfe62U7Q79l0Yy01L2Bnj5xNs6427k3Br8=";
     };
 
+    build-system = [ setuptools ];
+
     nativeCheckInputs = [
       pytestCheckHook
     ];
