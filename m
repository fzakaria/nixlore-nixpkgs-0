From: "sh4k0" <carlofedep@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.ovito: init at 3.14.1
Date: Fri, 05 Dec 2025 09:10:56 +0000
Message-ID: <468041.patch.e738a72f42e8@nixpkgs.nixlore.dev>
In-Reply-To: <468041@nixpkgs.nixlore.dev>
References: <468041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468041/commits/e738a72f42e8064865b32e96b346dacfdc4edcef
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ovito/default.nix          | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/ovito/default.nix

diff --git a/pkgs/development/python-modules/ovito/default.nix b/pkgs/development/python-modules/ovito/default.nix
new file mode 100644
index 000000000000..4b15819993ee
--- /dev/null
+++ b/pkgs/development/python-modules/ovito/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchurl,
+  autoPatchelfHook,
+  numpy,
+  traits,
+  pyside6,
+  pythonOlder,
+}:
+
+buildPythonPackage {
+  pname = "ovito";
+  version = "3.14.1";
+  format = "wheel";
+  disabled = pythonOlder "3.13";
+
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/76/6e/d9d636c5d6590f14cee5f9b4865f913a49f53bfc7f44104a33fc7233fa6f/ovito-3.14.1-cp313-cp313-manylinux_2_28_x86_64.whl";
+    hash = "sha256-GF30rBzgm/ChOLuAmkhD81j532SgQay0+NKg2Mdwqbg=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  autoPatchelfIgnoreMissingDeps = [
+    "libcuda.so.1"
+    "libnvidia-ml.so.1"
+  ];
+
+  dependencies = [
+    numpy
+    traits
+    pyside6
+  ];
+
+  meta = {
+    description = "OVITO python module enabling OVITO's I/O, analysis and rendering capabilities in standalone python scripts.";
+    homepage = "https://docs.ovito.org/python/index.html";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sh4k095 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb31006dc940..9b94ba3198ac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11329,6 +11329,8 @@ self: super: with self; {
 
   ovh = callPackage ../development/python-modules/ovh { };
 
+  ovito = callPackage ../development/python-modules/ovito { };
+
   ovmfvartool = callPackage ../development/python-modules/ovmfvartool { };
 
   ovoenergy = callPackage ../development/python-modules/ovoenergy { };
