From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.bittensor-core: init at 0.1.1
Date: Mon, 27 Jul 2026 17:56:26 +0000
Message-ID: <546372.patch.241fa7403c35@nixpkgs.nixlore.dev>
In-Reply-To: <546372@nixpkgs.nixlore.dev>
References: <546372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546372/commits/241fa7403c354c6a1bfe10cc4be602ca0a5062eb
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bittensor-core/default.nix | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/bittensor-core/default.nix

diff --git a/pkgs/development/python-modules/bittensor-core/default.nix b/pkgs/development/python-modules/bittensor-core/default.nix
new file mode 100644
index 000000000000..524fa9e0c788
--- /dev/null
+++ b/pkgs/development/python-modules/bittensor-core/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  rustPlatform,
+  pkg-config,
+  libsodium,
+  openssl,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bittensor-core";
+  version = "0.1.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "bittensor_core";
+    inherit (finalAttrs) version;
+    hash = "sha256-xAw0uZhjc0uoh/6bzFFp4IvqyV7vc6cPnrjkMLIvjLU=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-qpheM5oLcLOexjnlZCpgJKbpb3OjUvu4Z/QHq27CkFU=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ (with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ]);
+
+  buildInputs = [
+    libsodium
+    openssl
+  ];
+
+  # upstream builds both from source to keep its wheels manylinux-portable
+  env = {
+    OPENSSL_NO_VENDOR = true;
+    SODIUM_USE_PKG_CONFIG = true;
+  };
+
+  # no Python tests; the sole Rust test needs a localnet node
+  doCheck = false;
+
+  pythonImportsCheck = [ "bittensor_core" ];
+
+  meta = {
+    description = "Key, timelock and SCALE codec primitives for Bittensor clients";
+    homepage = "https://github.com/RaoFoundation/subtensor";
+    changelog = "https://pypi.org/project/bittensor-core/${finalAttrs.version}/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kilyanni ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3a5cfb8086f7..753b24968b4c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2441,6 +2441,8 @@ self: super: with self; {
 
   bittensor = callPackage ../development/python-modules/bittensor { };
 
+  bittensor-core = callPackage ../development/python-modules/bittensor-core { };
+
   bittensor-cli = callPackage ../development/python-modules/bittensor-cli { };
 
   bittensor-drand = callPackage ../development/python-modules/bittensor-drand { };
