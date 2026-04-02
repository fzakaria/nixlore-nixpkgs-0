From: "comonad" <comonad@a-stable.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.tikv-client: init at 0.0.4
Date: Thu, 02 Apr 2026 16:07:24 +0000
Message-ID: <506052.patch.8f33b3b3399c@nixpkgs.nixlore.dev>
In-Reply-To: <506052@nixpkgs.nixlore.dev>
References: <506052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506052/commits/8f33b3b3399c51d51d49326cdde1456d681db65e
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tikv-client/default.nix    | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/tikv-client/default.nix

diff --git a/pkgs/development/python-modules/tikv-client/default.nix b/pkgs/development/python-modules/tikv-client/default.nix
new file mode 100644
index 000000000000..ada798305b48
--- /dev/null
+++ b/pkgs/development/python-modules/tikv-client/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  rustPlatform,
+  pkg-config,
+  openssl,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "tikv-client";
+  version = "0.0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tikv";
+    repo = "client-py";
+    tag = finalAttrs.version;
+    hash = "sha256-/Q8fuGBaPpLpGRIHcIfAKtk0d03HW34LBgWvLRzlyIU=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-HC1KUg3r6nX2PhetPUKFduERTNKgG5dxsxi1sDOmDsE=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  env = {
+    RUSTC_BOOTSTRAP = true;
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  meta = {
+    description = "TiKV client in Python, supporting both synchronous and asynchronous API";
+    maintainers = [ lib.maintainers.definfo ];
+    license = lib.licenses.asl20;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62f1694ede0a..e88f147eee97 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19295,6 +19295,8 @@ self: super: with self; {
 
   tiktoken = callPackage ../development/python-modules/tiktoken { };
 
+  tikv-client = callPackage ../development/python-modules/tikv-client { };
+
   tiledb = callPackage ../development/python-modules/tiledb { inherit (pkgs) tiledb; };
 
   tilequant = callPackage ../development/python-modules/tilequant { };
