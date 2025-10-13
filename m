From: "monk3yd" <jegajardog@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.impit: init at 0.7.1
Date: Mon, 13 Oct 2025 03:49:08 +0000
Message-ID: <451547.patch.d0e69a716ff0@nixpkgs.nixlore.dev>
In-Reply-To: <451547@nixpkgs.nixlore.dev>
References: <451547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451547/commits/d0e69a716ff0519f183ac0adefe76fdd61b31952
X-GitHub-Login: monk3yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a Rust-based HTTP client required by the `crawlee` library.

Depends on `maturin` and `puccinialin`.

Builds successfully on x86_64-linux.
---
 .../python-modules/impit/default.nix          | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/impit/default.nix

diff --git a/pkgs/development/python-modules/impit/default.nix b/pkgs/development/python-modules/impit/default.nix
new file mode 100644
index 000000000000..c24b14d429a5
--- /dev/null
+++ b/pkgs/development/python-modules/impit/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  rustPlatform,
+  maturin,
+  puccinialin,
+  build,
+  hatchling,
+  setuptools,
+  cargo,
+  rustc,
+  perl,
+}:
+buildPythonPackage rec {
+  pname = "impit";
+  version = "0.7.1";
+  format = "pyproject";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-wK7e2InQi33vpGUqzAxloC9rpdlUTfbzC7BFiUif5t0=";
+  };
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    hash = "sha256-LH3cDn16VWSNk8xYk7l5AvnmoMk3dgdi+LSjq6vcAns=";
+  };
+  RUSTFLAGS = "--cfg reqwest_unstable";
+  nativeBuildInputs = [
+    build
+    hatchling
+    setuptools
+    maturin
+    puccinialin
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    perl
+  ];
+  pythonImportsCheck = [ "impit" ];
+  meta = with lib; {
+    description = "HTTP client with automatic browser fingerprint generation";
+    homepage = "https://github.com/apify/impit";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ monk3yd ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19ee75734515..fdd045c02a19 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7074,6 +7074,8 @@ self: super: with self; {
 
   impacket = callPackage ../development/python-modules/impacket { };
 
+  impit = callPackage ../development/python-modules/impit {};
+
   import-expression = callPackage ../development/python-modules/import-expression { };
 
   importlab = callPackage ../development/python-modules/importlab { };
