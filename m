From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python312Packages.geoarrow-rust-core: init at 0.2.0
Date: Sun, 21 Jul 2024 04:47:05 +0000
Message-ID: <328819.patch.f9115baca8d2@nixpkgs.nixlore.dev>
In-Reply-To: <328819@nixpkgs.nixlore.dev>
References: <328819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328819/commits/f9115baca8d2f1e5a40e280946c599089110c33a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

style fix
---
 .../geoarrow-rust-core/default.nix            | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/geoarrow-rust-core/default.nix

diff --git a/pkgs/development/python-modules/geoarrow-rust-core/default.nix b/pkgs/development/python-modules/geoarrow-rust-core/default.nix
new file mode 100644
index 000000000000..92aee1b20469
--- /dev/null
+++ b/pkgs/development/python-modules/geoarrow-rust-core/default.nix
@@ -0,0 +1,62 @@
+{
+  stdenv,
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  darwin,
+  geodatasets,
+  geopandas,
+}:
+
+buildPythonPackage rec {
+  pname = "geoarrow-rust-core";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "geoarrow";
+    repo = "geoarrow-rs";
+    rev = "refs/tags/rust-v${version}";
+    hash = "sha256-trOVsQKFz0/YyggpUJ63YADAOu/77eFcVtv0w2A88H8=";
+  };
+
+  sourceRoot = "${src.name}/python/core";
+
+  cargoDeps = rustPlatform.importCargoLock { lockFile = "${src}/python/core/Cargo.lock"; };
+
+  build-system = [ rustPlatform.maturinBuildHook ];
+
+  buildInputs = [ openssl ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    pkg-config
+  ];
+
+  # Needed to get openssl-sys to use pkgconfig.
+  OPENSSL_NO_VENDOR = 1;
+
+  dependencies = [
+    geodatasets
+    geopandas
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+  doCheck = false; # almost all tests rely on network to download data
+
+  pythonImportsCheck = [ "geoarrow.rust.core" ];
+
+  meta = {
+    description = "Metapackage for geoarrow.rust namespace";
+    homepage = "https://github.com/hukkin/mdformat-gfm";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 208db01f62b0..66485136dbee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5273,6 +5273,8 @@ self: super: with self; {
 
   geocachingapi = callPackage ../development/python-modules/geocachingapi { };
 
+  geoarrow-rust-core = callPackage ../development/python-modules/geoarrow-rust-core { };
+
   geocoder = callPackage ../development/python-modules/geocoder { };
 
   geodatasets = callPackage ../development/python-modules/geodatasets { };
