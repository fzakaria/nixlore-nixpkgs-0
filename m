From: "Aaditya Watwe" <aaditya.watwe@nominal.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] nominal: add nominal-streaming packages
Date: Wed, 21 Jan 2026 15:38:24 +0000
Message-ID: <482317.patch.f04a254cfb5b@nixpkgs.nixlore.dev>
In-Reply-To: <482317@nixpkgs.nixlore.dev>
References: <482317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482317/commits/f04a254cfb5b4f217722bcf10929ddeaf5c6ec3c
X-GitHub-Login: watwea-nominal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nominal-streaming/package.nix | 38 +++++++++
 .../nominal-streaming/default.nix             | 85 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  3 +
 3 files changed, 126 insertions(+)
 create mode 100644 pkgs/by-name/no/nominal-streaming/package.nix
 create mode 100644 pkgs/development/python-modules/nominal-streaming/default.nix

diff --git a/pkgs/by-name/no/nominal-streaming/package.nix b/pkgs/by-name/no/nominal-streaming/package.nix
new file mode 100644
index 000000000000..2c5ed97678bd
--- /dev/null
+++ b/pkgs/by-name/no/nominal-streaming/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  # fetchCrate,
+  fetchFromGitHub,
+  pkg-config,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "nominal-streaming";
+  version = "0.7.8";
+
+  # src = fetchCrate {
+  #   inherit pname version;
+  #   hash = "sha256-kjucdE044iAxZsqOqJls7LY3h8sRcXkQ7pIXvQ4WlbU=";
+  # };
+  src = fetchFromGitHub {
+    owner = "nominal-io";
+    repo = "nominal-streaming";
+    rev = "v${version}";
+    hash = "sha256-cg0xtdKbSOdrJVdHr2bVwcmTrRvEHHjh3U8VFGIL688=";
+  };
+
+  cargoHash = "sha256-1GQtkvE2VU6Dzm4ApnVbRI1F9M7kllIe7LMM07CU8f0=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [ ];
+
+  meta = {
+    description = "Rust library for streaming data into Nominal Core";
+    homepage = "https://github.com/nominal-io/nominal-streaming";
+    license = lib.licenses.unfree;
+    platforms = with lib.platforms; linux ++ darwin ++ windows;
+    maintainers = with lib.maintainers; [ alkasm ];
+  };
+}
diff --git a/pkgs/development/python-modules/nominal-streaming/default.nix b/pkgs/development/python-modules/nominal-streaming/default.nix
new file mode 100644
index 000000000000..31b9cc5ebeed
--- /dev/null
+++ b/pkgs/development/python-modules/nominal-streaming/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  python-dateutil,
+  pkg-config,
+  rustPlatform,
+  setuptools,
+  typing-extensions,
+  uv,
+}:
+let
+  version = "0.5.8";
+  nominal-streaming-src = fetchFromGitHub {
+    owner = "nominal-io";
+    repo = "nominal-streaming";
+    tag = "v${version}";
+    hash = "sha256-Lp4WziVtqYKpew8VhviKbImhMjXAeIZlxj/uEV9wqdE=";
+  };
+in
+
+# Nominal packages should be updated together
+# to ensure compatibility.
+# nixpkgs-update: no auto update
+buildPythonPackage rec {
+  pname = "nominal-streaming";
+  version = "0.5.8";
+  pyproject = true;
+
+  src = nominal-streaming-src;
+  sourceRoot = "source/py-nominal-streaming";
+
+  patchPhase = ''
+    runHook prePatch
+    cp ${src}/Cargo.lock ./
+    runHook postPatch
+  '';
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    patches = 
+    hash = "sha256-xjanEdZpX2kWJqi0dYXuvoJem9MBTWoU12uAzajsj84=";
+  };
+  # cargoDeps = rustPlatform.importCargoLock {
+  #   lockFile = "${nominal-streaming-src}/Cargo.lock";
+  #   # hash = "sha256-xjanEdZpX2kWJqi0dYXuvoJem9MBTWoU12uAzajsj84=";
+  # };
+
+  build-system = [
+    setuptools
+    uv
+  ]
+  ++ (with rustPlatform; [
+    bindgenHook
+    cargoSetupHook
+    maturinBuildHook
+  ]);
+
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ (with rustPlatform; [
+    bindgenHook
+    cargoSetupHook
+    maturinBuildHook
+  ]);
+
+  buildInputs = [ ];
+
+  dependencies = [
+    python-dateutil
+    typing-extensions
+  ];
+
+  # propagatedBuildInputs = [ nominal-streaming ];
+
+  pythonImportsCheck = [ "nominal_streaming" ];
+
+  meta = {
+    description = "Generated conjure client for the Nominal API";
+    homepage = "https://pypi.org/project/nominal-streaming/";
+    maintainers = with lib.maintainers; [ alkasm ];
+    license = lib.licenses.unfree;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0f172b404a1..d234e6eeb5df 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10960,6 +10960,9 @@ self: super: with self; {
 
   nominal-api-protos = callPackage ../development/python-modules/nominal-api-protos { };
 
+  # python bindings for nominal-streaming (rust package)
+  nominal-streaming-py = callPackage ../development/python-modules/nominal-streaming { };
+
   nominatim-api = callPackage ../by-name/no/nominatim/nominatim-api.nix { };
 
   nonbloat-db = callPackage ../development/python-modules/nonbloat-db { };
