From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python313Packages.zlib-state: init at 0.1.9
Date: Thu, 04 Sep 2025 11:11:33 +0000
Message-ID: <440120.patch.98f1dab167d9@nixpkgs.nixlore.dev>
In-Reply-To: <440120@nixpkgs.nixlore.dev>
References: <440120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440120/commits/98f1dab167d9cdc3b3de9f3cae8503c0d743f68a
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zlib-state/default.nix     | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/zlib-state/default.nix

diff --git a/pkgs/development/python-modules/zlib-state/default.nix b/pkgs/development/python-modules/zlib-state/default.nix
new file mode 100644
index 000000000000..98c7c13a3f72
--- /dev/null
+++ b/pkgs/development/python-modules/zlib-state/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  fetchFromGitHub,
+  zlib,
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "zlib-state";
+  version = "0.1.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "seanmacavaney";
+    repo = "zlib-state";
+    rev = "v${version}";
+    hash = "sha256-KOlBBJ9ivRjocftSYAGGHiViAcvAXWBv34FgMOKwu2s=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [ zlib ];
+
+  # Tell setuptools where to find zlib
+  buildInputs = [ zlib ];
+
+  pythonImportsCheck = [ "zlib_state" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlags = [ "test/test.py" ];
+
+  meta = {
+    description = "Low-level interface to the zlib library that enables capturing the decoding state";
+    homepage = "https://github.com/seanmacavaney/zlib-state";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gurjaka ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fa0c69ff5599..dfce7f8d6e41 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20444,6 +20444,8 @@ self: super: with self; {
 
   zlib-ng = callPackage ../development/python-modules/zlib-ng { inherit (pkgs) zlib-ng; };
 
+  zlib-state = callPackage ../development/python-modules/zlib-state { };
+
   zm-py = callPackage ../development/python-modules/zm-py { };
 
   zodb = callPackage ../development/python-modules/zodb { };
