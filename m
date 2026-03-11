From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.connectorx: init 0.4.5
Date: Wed, 11 Mar 2026 22:24:04 +0000
Message-ID: <499057.patch.d3e1411430fe@nixpkgs.nixlore.dev>
In-Reply-To: <499057@nixpkgs.nixlore.dev>
References: <499057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499057/commits/d3e1411430fe0f2c8a1464e252728b77e88942d9
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/connectorx/default.nix     | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/connectorx/default.nix

diff --git a/pkgs/development/python-modules/connectorx/default.nix b/pkgs/development/python-modules/connectorx/default.nix
new file mode 100644
index 000000000000..77ebe75443e3
--- /dev/null
+++ b/pkgs/development/python-modules/connectorx/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  rustPlatform,
+  maturin,
+  pkg-config,
+  openssl,
+  krb5-c,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "connectorx";
+  version = "0.4.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sfu-db";
+    repo = "connector-x";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gdd+YwPmm2h11VOVe7ei38mwEEjsdCfK7uTDNeY2UVY=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src sourceRoot;
+    hash = "sha256-jYHaVvjAo9MfyWcK3KSrtlSik4K23q4U5UMoPkEKO/E=";
+  };
+
+  sourceRoot = "source/connectorx-python";
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+    bindgenHook
+    pkg-config
+    krb5-c.dev
+  ];
+
+  build-system = [
+    maturin
+  ];
+
+  OPENSSL_NO_VENDOR = "1";
+  OPENSSL_DIR = openssl.out;
+  OPENSSL_INCLUDE_DIR = "${lib.getDev openssl}/include";
+
+  NIX_CFLAGS_COMPILE = "-I ${lib.getDev krb5-c}/include";
+  NIX_CFLAGS_LINK = "-L ${lib.getLib krb5-c}/lib";
+
+  meta = {
+    homepage = "https://github.com/sfu-db/connector-x";
+    changelog = "https://github.com/sfu-db/connector-x/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02476e5757f0..891cce0e74ab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3150,6 +3150,8 @@ self: super: with self; {
 
   connection-pool = callPackage ../development/python-modules/connection-pool { };
 
+  connectorx = callPackage ../development/python-modules/connectorx { krb5-c = pkgs.krb5; };
+
   connexion = callPackage ../development/python-modules/connexion { };
 
   connio = callPackage ../development/python-modules/connio { };
