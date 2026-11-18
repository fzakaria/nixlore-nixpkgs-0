From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.jax-jumpy: add optional-dependencies
Date: Wed, 18 Nov 2026 13:26:44 +0000
Message-ID: <589918.patch.f4ad901b4d11@nixpkgs.nixlore.dev>
In-Reply-To: <589918@nixpkgs.nixlore.dev>
References: <589918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589918/commits/f4ad901b4d118dbb8ceeeb0ad62432a7cc4b0c62
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jax-jumpy/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/jax-jumpy/default.nix b/pkgs/development/python-modules/jax-jumpy/default.nix
index 7ac2df825b37..28b5218673f7 100644
--- a/pkgs/development/python-modules/jax-jumpy/default.nix
+++ b/pkgs/development/python-modules/jax-jumpy/default.nix
@@ -3,6 +3,8 @@
   buildPythonPackage,
   fetchFromGitHub,
   numpy,
+  jax,
+  jaxlib,
   setuptools,
 }:
 
@@ -25,6 +27,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "jumpy" ];
 
+  optional-dependencies = {
+    jax = [
+      jax
+      jaxlib
+    ];
+  };
+
   meta = {
     description = "Jumpy is a common backend for NumPy and optionally JAX";
     homepage = "https://github.com/Farama-Foundation/Jumpy";
