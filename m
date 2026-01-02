From: "bas" <github.plated100@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pycambia: init at 0.1.0
Date: Fri, 02 Jan 2026 10:20:23 +0000
Message-ID: <476193.patch.cf07372a66b4@nixpkgs.nixlore.dev>
In-Reply-To: <476193@nixpkgs.nixlore.dev>
References: <476193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476193/commits/cf07372a66b4575b40c506d0c9d76ad3e03fc037
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2c62f010f900b3aa7bff4e414973d929fa02d1ce)
---
 .../python-modules/pycambia/default.nix       | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycambia/default.nix

diff --git a/pkgs/development/python-modules/pycambia/default.nix b/pkgs/development/python-modules/pycambia/default.nix
new file mode 100644
index 000000000000..2e23a766570a
--- /dev/null
+++ b/pkgs/development/python-modules/pycambia/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  openssl,
+  pkg-config,
+  pytestCheckHook,
+  rustPlatform,
+}:
+let
+  cargoLockPatch = (
+    fetchpatch {
+      name = "cargo.lock.patch";
+      url = "https://github.com/KyokoMiki/pycambia/commit/00446e13c20a461c323b119e16f3f57489ba662d.patch";
+      hash = "sha256-N7F67VRxfndoN8NllmGKEePOh3mgbjlNaToUvxh+IrE=";
+    }
+  );
+in
+buildPythonPackage rec {
+  pname = "pycambia";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "KyokoMiki";
+    repo = "pycambia";
+    tag = version;
+    hash = "sha256-ZflLy6Qa4tBlPZkTya3ELu463qcnRcMS57a6FfHpSNE=";
+  };
+
+  patches = [ cargoLockPatch ];
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    hash = "sha256-jmdf+Idg9PR4jgZ7bexPsAyGj86vGxLseTWXnhzP7+E=";
+    patches = [ cargoLockPatch ];
+  };
+
+  buildInputs = [ openssl ];
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "cambia" ];
+
+  meta = {
+    description = "Python wrapper for compact disc ripper log checking utility cambia";
+    homepage = "https://github.com/KyokoMiki/pycambia";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ undefined-landmark ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 52f5c37edf5f..258f4e27a14f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12897,6 +12897,8 @@ self: super: with self; {
 
   pycairo = callPackage ../development/python-modules/pycairo { inherit (pkgs.buildPackages) meson; };
 
+  pycambia = callPackage ../development/python-modules/pycambia { };
+
   pycangjie = callPackage ../development/python-modules/pycangjie {
     inherit (pkgs.buildPackages) meson;
   };
