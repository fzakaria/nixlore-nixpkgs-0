From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.vqgan-jax: migrate to pyproject
Date: Mon, 15 Jun 2026 16:51:46 +0000
Message-ID: <532019.patch.665baa5a9ec1@nixpkgs.nixlore.dev>
In-Reply-To: <532019@nixpkgs.nixlore.dev>
References: <532019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532019/commits/665baa5a9ec14bc69f86205eac32c6f46f201438
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vqgan-jax/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vqgan-jax/default.nix b/pkgs/development/python-modules/vqgan-jax/default.nix
index 3d07a2fc43d1..ba410f6f1ea6 100644
--- a/pkgs/development/python-modules/vqgan-jax/default.nix
+++ b/pkgs/development/python-modules/vqgan-jax/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   flax,
   jax,
   jaxlib,
@@ -19,11 +20,13 @@ buildPythonPackage {
     hash = "sha256-OZihAXpE0UsgauQ38XDmAF+lrIgz05uK0ro8SCdVsPc=";
   };
 
-  format = "setuptools";
+  build-system = [ setuptools ];
+
+  pyproject = true;
 
   buildInputs = [ jaxlib ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     flax
     jax
     transformers
