From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.iso4217parse: init at 0.6.2-unstable-2026-09-08
Date: Mon, 02 Nov 2026 19:44:56 +0000
Message-ID: <582379.patch.5759cf395ef5@nixpkgs.nixlore.dev>
In-Reply-To: <582379@nixpkgs.nixlore.dev>
References: <582379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582379/commits/5759cf395ef5dccea74cc3845166658f96bd0005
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
index 000000000000..25e6d1f28dcd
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
+  version = "0.6.2-unstable-2026-09-08";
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
index 74524abc957e..f309b8a1bd4a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8676,6 +8676,8 @@ self: super: with self; {
 
   iso4217 = callPackage ../development/python-modules/iso4217 { };
 
+  iso4217parse = callPackage ../development/python-modules/iso4217parse { };
+
   iso639-lang = callPackage ../development/python-modules/iso639-lang { };
 
   iso8601 = callPackage ../development/python-modules/iso8601 { };
