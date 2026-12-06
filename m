From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.kyber-py: init at 1.2
Date: Sun, 06 Dec 2026 20:10:55 +0000
Message-ID: <598438.patch.cc4cee27b5d8@nixpkgs.nixlore.dev>
In-Reply-To: <598438@nixpkgs.nixlore.dev>
References: <598438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598438/commits/cc4cee27b5d82da2e9931136073d04c62eab50fb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 2353234ccca1bf53b7fd0a023e37f7ee394e3b55)
---
 .../python-modules/kyber-py/default.nix       | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/kyber-py/default.nix

diff --git a/pkgs/development/python-modules/kyber-py/default.nix b/pkgs/development/python-modules/kyber-py/default.nix
new file mode 100644
index 000000000000..a39e19ee0506
--- /dev/null
+++ b/pkgs/development/python-modules/kyber-py/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  ecdsa,
+  pycryptodome,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "kyber-py";
+  version = "1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "GiacomoPope";
+    repo = "kyber-py";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-K/xPZ3lONR8zjGJKCj/ep2wEefW/H2apeJTcNQFNCH4=";
+  };
+
+  build-system = [ hatchling ];
+
+  optional-dependencies = {
+    pkcs = [ ecdsa ];
+  };
+
+  nativeCheckInputs = [
+    pycryptodome
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # needs ecdsa, which is marked insecure
+    "tests/test_pkcs.py"
+  ];
+
+  pythonImportsCheck = [ "kyber_py.ml_kem" ];
+
+  meta = {
+    description = "Pure python implementation of ML-KEM (FIPS 203) and CRYSTALS-Kyber";
+    homepage = "https://github.com/GiacomoPope/kyber-py";
+    changelog = "https://github.com/GiacomoPope/kyber-py/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ kalbasit ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ad76fbebd1c2..73306f103e30 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9441,6 +9441,8 @@ self: super: with self; {
 
   kvf = callPackage ../development/python-modules/kvf { };
 
+  kyber-py = callPackage ../development/python-modules/kyber-py { };
+
   l18n = callPackage ../development/python-modules/l18n { };
 
   la-panic = callPackage ../development/python-modules/la-panic { };
