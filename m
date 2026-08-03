From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pygtrie: enable tests
Date: Mon, 03 Aug 2026 21:28:45 +0000
Message-ID: <548942.patch.bbe958911c81@nixpkgs.nixlore.dev>
In-Reply-To: <548942@nixpkgs.nixlore.dev>
References: <548942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548942/commits/bbe958911c810c8bedd826fbc67d3c44565f0d9a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygtrie/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pygtrie/default.nix b/pkgs/development/python-modules/pygtrie/default.nix
index 8e7d4d823b81..b8fcfb686e90 100644
--- a/pkgs/development/python-modules/pygtrie/default.nix
+++ b/pkgs/development/python-modules/pygtrie/default.nix
@@ -3,6 +3,7 @@
   fetchPypi,
   buildPythonPackage,
   setuptools,
+  pytestCheckHook,
 }:
 buildPythonPackage (finalAttrs: {
   pname = "pygtrie";
@@ -19,6 +20,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  enabledTestPaths = [ "test.py" ];
+
   meta = {
     homepage = "https://github.com/mina86/pygtrie";
     description = "Trie data structure implementation";
