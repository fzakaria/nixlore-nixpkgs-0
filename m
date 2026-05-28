From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.pure-magic-rs: init at 0.2.2
Date: Thu, 28 May 2026 20:07:11 +0000
Message-ID: <525330.patch.1e9fe3478fdb@nixpkgs.nixlore.dev>
In-Reply-To: <525330@nixpkgs.nixlore.dev>
References: <525330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525330/commits/1e9fe3478fdba037fdbb94f05401f3b8ac916f96
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Safe Rust implementation of libmagic

https://github.com/qjerome/magic-rs
---
 .../python-modules/pure-magic-rs/default.nix  | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pure-magic-rs/default.nix

diff --git a/pkgs/development/python-modules/pure-magic-rs/default.nix b/pkgs/development/python-modules/pure-magic-rs/default.nix
new file mode 100644
index 000000000000..942eda4c7333
--- /dev/null
+++ b/pkgs/development/python-modules/pure-magic-rs/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  rustPlatform,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pure-magic-rs";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "qjerome";
+    repo = "magic-rs";
+    tag = "pure-magic-v${finalAttrs.version}";
+    hash = "sha256-YF4XmRQhtmtCNaXGys0e2wmzXb2aWauX6WqKtMU4B4E=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-VM2GtFBsixAtZNjBmfex4b7+Jt/dR9ZjUciUNd3gY/Y=";
+  };
+
+  buildAndTestSubdir = "python";
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pure_magic_rs" ];
+
+  meta = {
+    description = "Safe Rust implementation of libmagic";
+    homepage = "https://github.com/qjerome/magic-rs";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pure-magic-rs";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index efbf1334e33e..e5547b697ce5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13270,6 +13270,8 @@ self: super: with self; {
 
   pure-eval = callPackage ../development/python-modules/pure-eval { };
 
+  pure-magic-rs = callPackage ../development/python-modules/pure-magic-rs { };
+
   pure-pcapy3 = callPackage ../development/python-modules/pure-pcapy3 { };
 
   pure-protobuf = callPackage ../development/python-modules/pure-protobuf { };
