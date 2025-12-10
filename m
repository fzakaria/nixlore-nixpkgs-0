From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] python3Packages.uuid-utils: init at 0.12.0
Date: Wed, 10 Dec 2025 21:24:34 +0000
Message-ID: <469718.patch.5ab57534a5b6@nixpkgs.nixlore.dev>
In-Reply-To: <469718@nixpkgs.nixlore.dev>
References: <469718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469718/commits/5ab57534a5b6b8770b3a5058cb65034d6a46cf58
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for langsmith.
---
 .../python-modules/uuid-utils/default.nix     | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/uuid-utils/default.nix

diff --git a/pkgs/development/python-modules/uuid-utils/default.nix b/pkgs/development/python-modules/uuid-utils/default.nix
new file mode 100644
index 000000000000..122b3ee47087
--- /dev/null
+++ b/pkgs/development/python-modules/uuid-utils/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  maturin,
+  pytestCheckHook,
+  rustPlatform,
+}:
+
+buildPythonPackage rec {
+  pname = "uuid-utils";
+  version = "0.12.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "aminalaee";
+    repo = "uuid-utils";
+    tag = version;
+    hash = "sha256-oH+TA4UWet3ES247cQbl77hImcO5onfdn7uOIh2To4g=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname src version;
+    hash = "sha256-go032hrp47RlCIMkpUu8trIIRJX6g5yMHELH5l/KG7E=";
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  build-system = [
+    maturin
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # AssertionError comparing node numbers
+    # https://github.com/aminalaee/uuid-utils/issues/99
+    "test_getnode"
+  ];
+
+  pythonImportsCheck = [
+    "uuid_utils"
+  ];
+
+  meta = {
+    description = "Python bindings to Rust UUID";
+    homepage = "https://github.com/aminalaee/uuid-utils";
+    changelog = "https://github.com/aminalaee/uuid-utils/releases/tag/${src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sarahec ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eaad41ccd0b0..39579445d6af 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20039,6 +20039,8 @@ self: super: with self; {
 
   utitools = callPackage ../development/python-modules/utitools { };
 
+  uuid-utils = callPackage ../development/python-modules/uuid-utils { };
+
   uuid6 = callPackage ../development/python-modules/uuid6 { };
 
   uv = callPackage ../development/python-modules/uv { inherit (pkgs) uv; };
