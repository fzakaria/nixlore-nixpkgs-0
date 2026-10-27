From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imantics: fix version
Date: Tue, 27 Oct 2026 20:38:12 +0000
Message-ID: <579782.patch.f3ea0fdcc696@nixpkgs.nixlore.dev>
In-Reply-To: <579782@nixpkgs.nixlore.dev>
References: <579782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579782/commits/f3ea0fdcc69687f167af163f85fe718bacf6d276
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imantics/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/imantics/default.nix b/pkgs/development/python-modules/imantics/default.nix
index bd82c22c8d6a..79bb7a0a5d5d 100644
--- a/pkgs/development/python-modules/imantics/default.nix
+++ b/pkgs/development/python-modules/imantics/default.nix
@@ -7,12 +7,13 @@
   opencv-python,
   lxml,
   xmljson,
+  pyprojectVersionPatchHook,
   pytestCheckHook,
 }:
 
 buildPythonPackage {
   pname = "imantics";
-  version = "0.1.12";
+  version = "0.1.12-unstable-2020-09-17";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -31,6 +32,11 @@ buildPythonPackage {
     xmljson
   ];
 
+  nativeBuildInputs = [
+    # The 'imantics' derivation has version '0.1.12' but .dist-info/METADATA specifies version '0.1.13'.
+    pyprojectVersionPatchHook
+  ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "imantics" ];
