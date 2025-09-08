From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.utitools: init at 0.4.0
Date: Mon, 08 Sep 2025 19:25:05 +0000
Message-ID: <441280.patch.fb143d900a59@nixpkgs.nixlore.dev>
In-Reply-To: <441280@nixpkgs.nixlore.dev>
References: <441280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441280/commits/fb143d900a59d0b229eba54acf57bf8134971ee5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/utitools/default.nix       | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/utitools/default.nix

diff --git a/pkgs/development/python-modules/utitools/default.nix b/pkgs/development/python-modules/utitools/default.nix
new file mode 100644
index 000000000000..063a86a51c76
--- /dev/null
+++ b/pkgs/development/python-modules/utitools/default.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  pyobjc-core,
+  pyobjc-framework-Cocoa,
+
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "utitools";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "RhetTbull";
+    repo = "utitools";
+    tag = "v${version}";
+    hash = "sha256-oI+a+sc9+qi7aFP0dLINAQekib/9pZm10A5jhVIHWvo=";
+  };
+
+  build-system = [ flit-core ];
+  dependencies = lib.optionals stdenv.hostPlatform.isDarwin [
+    pyobjc-core
+    pyobjc-framework-Cocoa
+  ];
+
+  pythonImportsCheck = [ "utitools" ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Utilities for working with Uniform Type Identifiers";
+    homepage = "https://github.com/RhetTbull/utitools";
+    changelog = "https://github.com/RhetTbull/osxphotos/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 71eafd7d7331..665c4f959faf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19555,6 +19555,8 @@ self: super: with self; {
 
   utils = callPackage ../development/python-modules/utils { };
 
+  utitools = callPackage ../development/python-modules/utitools { };
+
   uuid6 = callPackage ../development/python-modules/uuid6 { };
 
   uv = callPackage ../development/python-modules/uv { inherit (pkgs) uv; };
