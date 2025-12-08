From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.general-sam: init at 1.0.3
Date: Mon, 08 Dec 2025 11:29:48 +0000
Message-ID: <468950.patch.e65069679858@nixpkgs.nixlore.dev>
In-Reply-To: <468950@nixpkgs.nixlore.dev>
References: <468950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468950/commits/e650696798582c878a9c3a12a4137cedc741d041
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/general-sam/default.nix    | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/general-sam/default.nix

diff --git a/pkgs/development/python-modules/general-sam/default.nix b/pkgs/development/python-modules/general-sam/default.nix
new file mode 100644
index 000000000000..9611dfaf988d
--- /dev/null
+++ b/pkgs/development/python-modules/general-sam/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  pytest,
+  cargo,
+  rustc,
+}:
+
+buildPythonPackage rec {
+  pname = "general-sam";
+  version = "1.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ModelTC";
+    repo = "general-sam-py";
+    rev = "v${version}";
+    hash = "sha256-++6Z9Ocee4QFN1u0nK/g9uGdmB1UYnfHhhJj74zboCE=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-8HHIM1Abz5KxnVphFFNJp6L3D6iPeoB7qVmxy11CUZs=";
+  };
+
+  build-system = [
+    cargo
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
+  ];
+
+  optional-dependencies = {
+    test = [
+      pytest
+    ];
+  };
+
+  pythonImportsCheck = [
+    "general_sam"
+  ];
+
+  meta = {
+    description = "General suffix automaton implementation";
+    homepage = "https://github.com/ModelTC/general-sam-py";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ BatteredBunny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 339343ae94b1..7dd1a1032a10 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5913,6 +5913,8 @@ self: super: with self; {
 
   genanki = callPackage ../development/python-modules/genanki { };
 
+  general-sam = callPackage ../development/python-modules/general-sam { };
+
   generic = callPackage ../development/python-modules/generic { };
 
   genie-partner-sdk = callPackage ../development/python-modules/genie-partner-sdk { };
