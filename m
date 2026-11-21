From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.linode-api: remove
Date: Sat, 21 Nov 2026 20:53:18 +0000
Message-ID: <591465.patch.fd26368a96a5@nixpkgs.nixlore.dev>
In-Reply-To: <591465@nixpkgs.nixlore.dev>
References: <591465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591465/commits/fd26368a96a5fd99ea45aa0c472609e2f819c81e
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/linode-api/default.nix     | 55 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 57 deletions(-)
 delete mode 100644 pkgs/development/python-modules/linode-api/default.nix

diff --git a/pkgs/development/python-modules/linode-api/default.nix b/pkgs/development/python-modules/linode-api/default.nix
deleted file mode 100644
index 66e419bf512d..000000000000
--- a/pkgs/development/python-modules/linode-api/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  requests,
-  polling,
-  deprecated,
-  pytestCheckHook,
-  mock,
-  httpretty,
-}:
-
-buildPythonPackage rec {
-  pname = "linode-api";
-  version = "5.46.0";
-  pyproject = true;
-
-  # Sources from Pypi exclude test fixtures
-  src = fetchFromGitHub {
-    owner = "linode";
-    repo = "linode_api4-python";
-    tag = "v${version}";
-    hash = "sha256-d9VgHHbyEcFHy3bM2KpuwUN3Su7ABYqYRWL+nOZ1Xd4=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    requests
-    polling
-    deprecated
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    mock
-    httpretty
-  ];
-
-  disabledTestPaths = [
-    # needs api token
-    "test/integration"
-  ];
-
-  pythonImportsCheck = [ "linode_api4" ];
-
-  meta = {
-    description = "Python library for the Linode API v4";
-    homepage = "https://github.com/linode/linode_api4-python";
-    changelog = "https://github.com/linode/linode_api4-python/releases/tag/${src.tag}";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ glenns ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1a14a54d3f3b..d3d7e7c5be33 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -415,6 +415,7 @@ mapAliases {
   line_profiler = throw "'line_profiler' has been renamed to/replaced by 'line-profiler'"; # Converted to throw 2025-10-29
   linear-garage-door = throw "'linear-garage-door' has been superseded by 'nice-go'"; # Added 2025-11-16
   linear_operator = throw "'linear_operator' has been renamed to/replaced by 'linear-operator'"; # Converted to throw 2025-10-29
+  linode-api = linode-api4; # added 2026-11-22
   llama-cloud-services = throw "'llama-cloud-services' has been removed as it was deprecated upstream in favor of 'llama-cloud'"; # Added 2026-03-25
   llama-index-embeddings-gemini = throw "'llama-index-embeddings-gemini' has been removed as it was deprecated upstream in favor of 'llama-index-embeddings-google-genai'"; # Added 2026-03-25
   llama-index-embeddings-google = throw "'llama-index-embeddings-google' has been removed as it was deprecated upstream in favor of 'llama-index-embeddings-google-genai'"; # Added 2026-03-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6e613b6226b..e581d6eac1a3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10110,8 +10110,6 @@ self: super: with self; {
 
   linode = callPackage ../development/python-modules/linode { };
 
-  linode-api = callPackage ../development/python-modules/linode-api { };
-
   linode-api4 = callPackage ../development/python-modules/linode-api4 { };
 
   linode-metadata = callPackage ../development/python-modules/linode-metadata { };
