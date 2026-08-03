From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.phonors: init at 0.3.0
Date: Mon, 03 Aug 2026 06:36:58 +0000
Message-ID: <548698.patch.b5c02ed632ab@nixpkgs.nixlore.dev>
In-Reply-To: <548698@nixpkgs.nixlore.dev>
References: <548698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548698/commits/b5c02ed632ab36a1f80fbfbb6d58a24943b63621
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python module implemented in Rust for Phonopy

https://github.com/phonopy/phonors
---
 .../python-modules/phonors/default.nix        | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/phonors/default.nix

diff --git a/pkgs/development/python-modules/phonors/default.nix b/pkgs/development/python-modules/phonors/default.nix
new file mode 100644
index 000000000000..a620117a0c08
--- /dev/null
+++ b/pkgs/development/python-modules/phonors/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  cargo,
+  fetchFromGitHub,
+  nix-update-script,
+  rustc,
+  rustPlatform,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "phonors";
+  version = "0.3.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "phonopy";
+    repo = "phonors";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oQxOEjEJPSQcQsvjUrUnnsY7otW9VdkVe2RA/3H+K0g=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-XscNamcwVXauJo2KKde68bDyo2NTiO6wECTMreHk5aY=";
+  };
+
+  build-system = [
+    cargo
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "phonors" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python module implemented in Rust for Phonopy";
+    homepage = "https://github.com/phonopy/phonors";
+    changelog = "https://github.com/phonopy/phonors/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df6b03ec5ba0..87ca6064311e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13122,6 +13122,8 @@ self: super: with self; {
 
   phonopy = callPackage ../development/python-modules/phonopy { };
 
+  phonors = callPackage ../development/python-modules/phonors { };
+
   photutils = callPackage ../development/python-modules/photutils { };
 
   phply = callPackage ../development/python-modules/phply { };
