From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.async-substrate-interface: drop
Date: Mon, 27 Jul 2026 17:56:32 +0000
Message-ID: <546372.patch.2da3773043ef@nixpkgs.nixlore.dev>
In-Reply-To: <546372@nixpkgs.nixlore.dev>
References: <546372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546372/commits/2da3773043ef47c6b30d85bea44478c39be7d895
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../async-substrate-interface/default.nix     | 67 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 69 deletions(-)
 delete mode 100644 pkgs/development/python-modules/async-substrate-interface/default.nix

diff --git a/pkgs/development/python-modules/async-substrate-interface/default.nix b/pkgs/development/python-modules/async-substrate-interface/default.nix
deleted file mode 100644
index 9a833a6693b1..000000000000
--- a/pkgs/development/python-modules/async-substrate-interface/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  aiosqlite,
-  cyscale,
-  websockets,
-  xxhash,
-  pytestCheckHook,
-  pytest-asyncio,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "async-substrate-interface";
-  version = "2.2.1";
-  pyproject = true;
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "latent-to";
-    repo = "async-substrate-interface";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-JEyB2UyvtTWIszuJ8Hf9S6WzK+Hb4L1L36E/KywfkYw=";
-  };
-
-  # On darwin the sandbox isolation is not as strict as on linux,
-  # and we can get permission erros when trying to create/delete arbitrary dirs in /tmp
-  postPatch = lib.optionalString stdenv.isDarwin ''
-    substituteInPlace tests/unit_tests/test_types.py \
-      --replace-fail '/tmp/async-substrate-interface-test-cache' "$(mktemp -d)/cache"
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    aiosqlite
-    cyscale
-    websockets
-    xxhash
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-asyncio
-  ];
-
-  # these tests open a live websocket/subtensor endpoint, unavailable in the build sandbox
-  disabledTestPaths = [
-    "tests/integration_tests"
-    "tests/e2e_tests"
-    "tests/unit_tests/sync/test_block.py"
-  ];
-
-  pythonImportsCheck = [ "async_substrate_interface" ];
-
-  meta = {
-    description = "Modernised py-substrate-interface and associated utils";
-    longDescription = "This project provides an asynchronous interface for interacting with Substrate-based blockchains. It is based on the py-substrate-interface project.";
-    homepage = "https://github.com/latent-to/async-substrate-interface";
-    changelog = "https://github.com/latent-to/async-substrate-interface/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kilyanni ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c30761fc758c..b9e1bc0722a2 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -102,6 +102,7 @@ mapAliases {
   astropy-extension-helpers = extension-helpers; # Added 2025-10-15
   asyauth-bad = throw "'asyauth-bad' has been renamed to/replaced by 'badauth'"; # added 2025-11-06
   async-dns = throw "'async-dns' has been removed as it was unmaintained upstream"; # Added 2026-03-23
+  async-substrate-interface = throw "'async-substrate-interface' was removed because 'bittensor' 11 replaced it with its own transport"; # Added 2026-07-26
   async_generator = throw "'async_generator' has been renamed to/replaced by 'async-generator'"; # Converted to throw 2025-10-29
   async_stagger = throw "'async_stagger' has been renamed to/replaced by 'async-stagger'"; # Converted to throw 2025-10-29
   asyncio-nats-client = throw "'asyncio-nats-client' has been renamed to/replaced by 'nats-py'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8b3ac0756df8..df6b03ec5ba0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1457,8 +1457,6 @@ self: super: with self; {
 
   async-stagger = callPackage ../development/python-modules/async-stagger { };
 
-  async-substrate-interface = callPackage ../development/python-modules/async-substrate-interface { };
-
   async-tiff = callPackage ../development/python-modules/async-tiff { };
 
   async-timeout = callPackage ../development/python-modules/async-timeout { };
