From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.base32-crockford: init at 0.3.0
Date: Mon, 25 May 2026 02:49:20 +0000
Message-ID: <523852.patch.2ee8417739d5@nixpkgs.nixlore.dev>
In-Reply-To: <523852@nixpkgs.nixlore.dev>
References: <523852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523852/commits/2ee8417739d530d295aaf0e9231f7f3b80d2ffe5
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pyrox <pyrox@pyrox.dev>
---
 .../base32-crockford/default.nix              | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/base32-crockford/default.nix

diff --git a/pkgs/development/python-modules/base32-crockford/default.nix b/pkgs/development/python-modules/base32-crockford/default.nix
new file mode 100644
index 000000000000..276dce4acb53
--- /dev/null
+++ b/pkgs/development/python-modules/base32-crockford/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "base32-crockford";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jbittel";
+    repo = "base32-crockford";
+    tag = finalAttrs.version;
+    hash = "sha256-Msy5xHG0mIm8CEEvUVOmczAndjpyp9ZakHrqc9LxKAs=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlags = [ "test.py" ];
+
+  pythonImportsCheck = [ "base32_crockford" ];
+
+  meta = {
+    description = "Python implementation of Douglas Crockford's base32 encoding scheme";
+    homepage = "https://github.com/jbittel/base32-crockford";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa88406b47d7..f79c481a90b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2267,6 +2267,8 @@ self: super: with self; {
 
   base2048 = callPackage ../development/python-modules/base2048 { };
 
+  base32-crockford = callPackage ../development/python-modules/base32-crockford { };
+
   base36 = callPackage ../development/python-modules/base36 { };
 
   base58 = callPackage ../development/python-modules/base58 { };
