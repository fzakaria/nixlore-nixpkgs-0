From: "monk3yd" <jegajardog@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.maturin: fix 1.9.6
Date: Mon, 13 Oct 2025 03:49:07 +0000
Message-ID: <451547.patch.248bee178fba@nixpkgs.nixlore.dev>
In-Reply-To: <451547@nixpkgs.nixlore.dev>
References: <451547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451547/commits/248bee178fba9bc220c9c3f5d5186b20010c0501
X-GitHub-Login: monk3yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/maturin/default.nix        | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/maturin/default.nix

diff --git a/pkgs/development/python-modules/maturin/default.nix b/pkgs/development/python-modules/maturin/default.nix
new file mode 100644
index 000000000000..a23f57ea182b
--- /dev/null
+++ b/pkgs/development/python-modules/maturin/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  rustPlatform,
+  setuptools-rust,
+  cargo,
+  rustc,
+}:
+buildPythonPackage rec {
+  pname = "maturin";
+  version = "1.9.6";
+  format = "pyproject";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-LCrjcUSBHTZVCYie1yILBZhIfxJ4wkQYKcOr9WzGMko=";
+  };
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    setuptools-rust
+  ];
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    hash = "sha256-hNFbRtt/sVlEffu7RgXxC1NHzakP8miMyHIV/cf4sfM=";
+  };
+  pythonImportsCheck = [ "maturin" ];
+  meta = with lib; {
+    description = "Build and publish crates with pyo3, cffi and uniffi bindings as well as rust binaries as python packages";
+    homepage = "https://github.com/pyo3/maturin";
+    license = with licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with maintainers; [ monk3yd ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5e1f043cc91b..19ee75734515 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9104,6 +9104,8 @@ self: super: with self; {
 
   mattermostdriver = callPackage ../development/python-modules/mattermostdriver { };
 
+  maturin = callPackage ../development/python-modules/maturin { };
+
   maubot = callPackage ../tools/networking/maubot { };
 
   mautrix = callPackage ../development/python-modules/mautrix { };
