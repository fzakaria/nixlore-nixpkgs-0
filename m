From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python3Packages.arsc-writer: init at 0.1.0
Date: Wed, 18 Nov 2026 14:43:37 +0000
Message-ID: <589941.patch.b05921ab20f9@nixpkgs.nixlore.dev>
In-Reply-To: <589941@nixpkgs.nixlore.dev>
References: <589941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589941/commits/b05921ab20f9f04a6b3daccfb90fb1591d02ba35
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/arsc-writer/default.nix    | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/arsc-writer/default.nix

diff --git a/pkgs/development/python-modules/arsc-writer/default.nix b/pkgs/development/python-modules/arsc-writer/default.nix
new file mode 100644
index 000000000000..6d2886f86dc2
--- /dev/null
+++ b/pkgs/development/python-modules/arsc-writer/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  uv-build,
+  lxml,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "arsc-writer";
+  version = "0.1.0";
+
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # nixpkgs-update: no auto update
+  # Only weblate uses this and we want to follow its version constraints
+  src = fetchFromGitHub {
+    owner = "WeblateOrg";
+    repo = "arsc-writer";
+    tag = finalAttrs.version;
+    hash = "sha256-iVtuGi5/bYT18gBSEcR68nqft4RIwmP7yLD+WGJYvWs=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.12.13,<0.13" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    lxml
+  ];
+
+  pythonRelaxDeps = [ "lxml" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "arsc_writer" ];
+
+  meta = {
+    description = "A pure-Python library for generating Android resource tables (ARSC) with support for strings, plurals, and styled text";
+    homepage = "https://github.com/WeblateOrg/arsc-writer";
+    changelog = "https://github.com/WeblateOrg/arsc-writer/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ erictapen ];
+  };
+
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8b88512b2edf..4ded925ae5f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1389,6 +1389,8 @@ self: super: with self; {
 
   arxiv2bib = callPackage ../development/python-modules/arxiv2bib { };
 
+  arsc-writer = callPackage ../development/python-modules/arsc-writer { };
+
   asana = callPackage ../development/python-modules/asana { };
 
   ascii-magic = callPackage ../development/python-modules/ascii-magic { };
