From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jax-jumpy: drop
Date: Wed, 18 Nov 2026 18:55:32 +0000
Message-ID: <590024.patch.3fb792ec1a9c@nixpkgs.nixlore.dev>
In-Reply-To: <590024@nixpkgs.nixlore.dev>
References: <590024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590024/commits/3fb792ec1a9c4e7cc15e23d20a1f225277823b6f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jax-jumpy/default.nix      | 43 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/development/python-modules/jax-jumpy/default.nix

diff --git a/pkgs/development/python-modules/jax-jumpy/default.nix b/pkgs/development/python-modules/jax-jumpy/default.nix
deleted file mode 100644
index 05f7ebe5ded6..000000000000
--- a/pkgs/development/python-modules/jax-jumpy/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  numpy,
-  jax,
-  jaxlib,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "jax-jumpy";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "Farama-Foundation";
-    repo = "jumpy";
-    tag = finalAttrs.version;
-    hash = "sha256-tPQ/v2AVnAEC+08BVAvvgJ8Pj89nXZSn2tQ6nxXuSfA=";
-  };
-
-  pyproject = true;
-
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [ numpy ];
-
-  pythonImportsCheck = [ "jumpy" ];
-
-  optional-dependencies = {
-    jax = [
-      jax
-      jaxlib
-    ];
-  };
-
-  meta = {
-    description = "Jumpy is a common backend for NumPy and optionally JAX";
-    homepage = "https://github.com/Farama-Foundation/Jumpy";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b19e5fbf8cfa..0d86ab49f951 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -366,6 +366,7 @@ mapAliases {
   jaraco_logging = throw "'jaraco_logging' has been renamed to/replaced by 'jaraco-logging'"; # Converted to throw 2025-10-29
   jaraco_stream = throw "'jaraco_stream' has been renamed to/replaced by 'jaraco-stream'"; # Converted to throw 2025-10-29
   jaraco_text = throw "'jaraco_text' has been renamed to/replaced by 'jaraco-text'"; # Converted to throw 2025-10-29
+  jax-jumpy = throw "'jax-jumpy' is unmaintained and incompatible with recent jax versions"; # Added 2026-11-18
   JayDeBeApi = throw "'JayDeBeApi' has been renamed to/replaced by 'jaydebeapi'"; # Converted to throw 2025-10-29
   jfx-bridge = throw "'jfx-bridge' has been removed as it was unmaintained upstream"; # Added 2026-04-05
   jinja2_pluralize = throw "'jinja2_pluralize' has been renamed to/replaced by 'jinja2-pluralize'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5397bad75eec..3ddc4c16627d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8868,8 +8868,6 @@ self: super: with self; {
 
   jax-cuda13-plugin = callPackage ../development/python-modules/jax-cuda13-plugin { };
 
-  jax-jumpy = callPackage ../development/python-modules/jax-jumpy { };
-
   jax-tap = callPackage ../development/python-modules/jax-tap { };
 
   jaxlib = jaxlib-bin;
