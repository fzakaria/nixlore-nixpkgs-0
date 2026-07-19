From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.babelgladeextractor: enable tests
Date: Sun, 19 Jul 2026 00:46:02 +0000
Message-ID: <543370.patch.9c45cfe0f997@nixpkgs.nixlore.dev>
In-Reply-To: <543370@nixpkgs.nixlore.dev>
References: <543370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543370/commits/9c45cfe0f997dc1733f12b6535940c2bb5f5ed1e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/babelgladeextractor/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/babelgladeextractor/default.nix b/pkgs/development/python-modules/babelgladeextractor/default.nix
index b08ab5a525ce..cce37be7548d 100644
--- a/pkgs/development/python-modules/babelgladeextractor/default.nix
+++ b/pkgs/development/python-modules/babelgladeextractor/default.nix
@@ -5,6 +5,7 @@
   fetchPypi,
   setuptools,
   babel,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -30,6 +31,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "babelglade" ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   meta = {
     homepage = "https://github.com/gnome-keysign/babel-glade";
     description = "Babel Glade XML files translatable strings extractor";
