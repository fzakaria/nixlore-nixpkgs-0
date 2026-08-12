From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iso4217parse: init at 0.6.2
Date: Wed, 12 Aug 2026 15:27:47 +0000
Message-ID: <551922.patch.62daba143da8@nixpkgs.nixlore.dev>
In-Reply-To: <551922@nixpkgs.nixlore.dev>
References: <551922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551922/commits/62daba143da8a038485e09ffae1772e81d4140ef
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs https://github.com/tammoippen/iso4217parse/pull/20
---
 .../python-modules/iso4217parse/default.nix   | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/iso4217parse/default.nix

diff --git a/pkgs/development/python-modules/iso4217parse/default.nix b/pkgs/development/python-modules/iso4217parse/default.nix
new file mode 100644
index 000000000000..e4c762df04c0
--- /dev/null
+++ b/pkgs/development/python-modules/iso4217parse/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  poetry-core,
+  fetchpatch,
+  pytest-cov-stub,
+  pytestCheckHook,
+  iso3166,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "iso4217parse";
+  version = "0.6.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tammoippen";
+    repo = "iso4217parse";
+    # need unreleased https://github.com/tammoippen/iso4217parse/pull/20
+    rev = "4b1e1ae9c4e800b232f5f2a9a866db80be82cd6d";
+    hash = "sha256-pFCvJEBnCeUIrYe8ebl+dxSZpYtClSIR7V74vdddmg4=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  pythonImportsCheck = [
+    "iso4217parse"
+  ];
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+    iso3166
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Parse currencies (symbols and codes) from and to ISO4217";
+    homepage = "https://github.com/tammoippen/iso4217parse";
+    changelog = "https://github.com/tammoippen/iso4217parse/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dwoffinden ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ec42e7b262a..c3876cfc32c9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8674,6 +8674,8 @@ self: super: with self; {
 
   iso4217 = callPackage ../development/python-modules/iso4217 { };
 
+  iso4217parse = callPackage ../development/python-modules/iso4217parse { };
+
   iso639-lang = callPackage ../development/python-modules/iso639-lang { };
 
   iso8601 = callPackage ../development/python-modules/iso8601 { };
