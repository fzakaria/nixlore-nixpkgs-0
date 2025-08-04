From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinyio: init at 0.2.0
Date: Mon, 04 Aug 2025 21:32:33 +0000
Message-ID: <431032.patch.a980ce7a4444@nixpkgs.nixlore.dev>
In-Reply-To: <431032@nixpkgs.nixlore.dev>
References: <431032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431032/commits/a980ce7a44444fc018d82c13898df6b32b5f52ca
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tinyio/default.nix         | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/tinyio/default.nix

diff --git a/pkgs/development/python-modules/tinyio/default.nix b/pkgs/development/python-modules/tinyio/default.nix
new file mode 100644
index 000000000000..eff689b2d5ea
--- /dev/null
+++ b/pkgs/development/python-modules/tinyio/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "tinyio";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "patrick-kidger";
+    repo = "tinyio";
+    tag = "v${version}";
+    hash = "sha256-5Fk+/tT6mkyIosRKTFG5XuFtAM5wy3v0npiJjN47WV8=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  pythonImportsCheck = [ "tinyio" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # AssertionError
+    # assert 0 >= 4, where 0 = sum([False, False, False, False, False])
+    "test_sleep"
+  ];
+
+  meta = {
+    description = "Dead-simple event loop for Python";
+    homepage = "https://github.com/patrick-kidger/tinyio";
+    changelog = "https://github.com/patrick-kidger/tinyio/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7457cb63d539..4fa6ef406990 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18047,6 +18047,8 @@ self: super: with self; {
 
   tinyhtml5 = callPackage ../development/python-modules/tinyhtml5 { };
 
+  tinyio = callPackage ../development/python-modules/tinyio { };
+
   tinyobjloader-py = callPackage ../development/python-modules/tinyobjloader-py { };
 
   tinyrecord = callPackage ../development/python-modules/tinyrecord { };
