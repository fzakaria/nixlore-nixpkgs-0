From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pyln-proto: init at 26.06.9
Date: Thu, 08 Oct 2026 16:43:43 +0000
Message-ID: <571797.patch.35417094372d@nixpkgs.nixlore.dev>
In-Reply-To: <571797@nixpkgs.nixlore.dev>
References: <571797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571797/commits/35417094372d20e76f3819c832d9243332fcde65
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyln-proto/default.nix     | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyln-proto/default.nix

diff --git a/pkgs/development/python-modules/pyln-proto/default.nix b/pkgs/development/python-modules/pyln-proto/default.nix
new file mode 100644
index 000000000000..f72ae85c2399
--- /dev/null
+++ b/pkgs/development/python-modules/pyln-proto/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  base58,
+  bitstring,
+  coincurve,
+  cryptography,
+  pysocks,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pyln-proto";
+  version = "26.06.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ElementsProject";
+    repo = "lightning";
+    tag = "v${version}";
+    hash = "sha256-RhCe8m0/1ge0r6pNa3oQENg2wu8UvRtERqX5QJsHQjo=";
+  };
+
+  postUnpack = ''
+    sourceRoot=$sourceRoot/contrib/pyln-proto
+  '';
+
+  # Upstream uses this fork for Python 3.14 wheels; nixpkgs builds coincurve
+  # from source and does not need the fork.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'coincurve-cp314-fix' 'coincurve'
+  '';
+
+  build-system = [ hatchling ];
+
+  pythonRelaxDeps = [ "coincurve" ];
+
+  dependencies = [
+    base58
+    bitstring
+    coincurve
+    cryptography
+    pysocks
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonNamespaces = [ "pyln" ];
+
+  pythonImportsCheck = [ "pyln.proto" ];
+
+  meta = {
+    description = "Lightning Network protocol library for testing and tooling";
+    homepage = "https://github.com/ElementsProject/lightning/tree/master/contrib/pyln-proto";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ prusnak ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 958d7c2b50ed..a35c30450bff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15426,6 +15426,8 @@ self: super: with self; {
 
   pylitterbot = callPackage ../development/python-modules/pylitterbot { };
 
+  pyln-proto = callPackage ../development/python-modules/pyln-proto { };
+
   pylnk3 = callPackage ../development/python-modules/pylnk3 { };
 
   pyloadapi = callPackage ../development/python-modules/pyloadapi { };
