From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vqgan-jax: drop
Date: Thu, 06 Aug 2026 22:08:01 +0000
Message-ID: <550012.patch.d5a26f3c8362@nixpkgs.nixlore.dev>
In-Reply-To: <550012@nixpkgs.nixlore.dev>
References: <550012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550012/commits/d5a26f3c8362fc7a413b9bcdb50c8d6848d5fc6b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vqgan-jax/default.nix      | 47 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/development/python-modules/vqgan-jax/default.nix

diff --git a/pkgs/development/python-modules/vqgan-jax/default.nix b/pkgs/development/python-modules/vqgan-jax/default.nix
deleted file mode 100644
index 5c76aa7d2c68..000000000000
--- a/pkgs/development/python-modules/vqgan-jax/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  flax,
-  jax,
-  jaxlib,
-  transformers,
-}:
-
-buildPythonPackage {
-  pname = "vqgan-jax";
-  version = "unstable-2022-04-20";
-  pyproject = true;
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "patil-suraj";
-    repo = "vqgan-jax";
-    rev = "1be20eee476e5d35c30e4ec3ed12222018af8ce4";
-    hash = "sha256-OZihAXpE0UsgauQ38XDmAF+lrIgz05uK0ro8SCdVsPc=";
-  };
-
-  build-system = [ setuptools ];
-
-  buildInputs = [ jaxlib ];
-
-  dependencies = [
-    flax
-    jax
-    transformers
-  ];
-
-  doCheck = false;
-
-  pythonImportsCheck = [ "vqgan_jax" ];
-
-  meta = {
-    description = "JAX implementation of VQGAN";
-    homepage = "https://github.com/patil-suraj/vqgan-jax";
-    # license unknown: https://github.com/patil-suraj/vqgan-jax/issues/9
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ r-burns ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3c51726f32cd..b25dd07de114 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -755,6 +755,7 @@ mapAliases {
   ViennaRNA = throw "'ViennaRNA' has been renamed to/replaced by 'viennarna'"; # Converted to throw 2025-10-29
   vncdo = vncdotool; # Added 2026-06-30
   volvooncall = throw "'volvooncall' was removed because Home Assistant dropped the integration"; # added 2026-07-20
+  vqgan-jax = throw "'vqgan-jax' has been removed, as it was unmaintained upstream and has unclear license"; # Added 2026-08-07
   vulcan-api = throw "vulcan-api has been removed. Their API has changed and they don't allow access from unofficial software anymore."; # added 2025-09-05
   vxi11 = throw "'vxi11' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-27
   Wand = throw "'Wand' has been renamed to/replaced by 'wand'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 556c2b6dd7c4..a3b5eea21bbf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22248,8 +22248,6 @@ self: super: with self; {
 
   vprof = callPackage ../development/python-modules/vprof { };
 
-  vqgan-jax = callPackage ../development/python-modules/vqgan-jax { };
-
   vsts = callPackage ../development/python-modules/vsts { };
 
   vsts-cd-manager = callPackage ../development/python-modules/vsts-cd-manager { };
