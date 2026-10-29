From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.liblore: init at 0.10.1
Date: Thu, 29 Oct 2026 09:19:56 +0000
Message-ID: <580432.patch.60307f663a6d@nixpkgs.nixlore.dev>
In-Reply-To: <580432@nixpkgs.nixlore.dev>
References: <580432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580432/commits/60307f663a6d3455b5fdb1014ed86e439bf0b31f
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/liblore/default.nix        | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/liblore/default.nix

diff --git a/pkgs/development/python-modules/liblore/default.nix b/pkgs/development/python-modules/liblore/default.nix
new file mode 100644
index 000000000000..8451631a78b7
--- /dev/null
+++ b/pkgs/development/python-modules/liblore/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchzip,
+  setuptools,
+  requests,
+  responses,
+  authheaders,
+  pytestCheckHook,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "liblore";
+  version = "0.10.1";
+  pyproject = true;
+
+  src = fetchzip {
+    url = "https://git.kernel.org/pub/scm/utils/liblore/liblore.git/snapshot/${version}.tar.gz";
+    hash = "sha256-rJ66JfPhGQYjqUOTXOacCFUlZqBAhT4S7by52zc/5Oc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    authheaders
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    responses
+    typing-extensions
+  ];
+
+  meta = {
+    description = "Python library for fetching and parsing threads from lore.kernel.org and other public-inbox servers";
+    homepage = "https://git.kernel.org/pub/scm/utils/liblore/liblore.git";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ feyorsh ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 646ccb143b2d..5decdee8b4fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9777,6 +9777,8 @@ self: super: with self; {
     libloot-native = pkgs.libloot;
   };
 
+  liblore = callPackage ../development/python-modules/liblore { };
+
   liblp = callPackage ../development/python-modules/liblp { };
 
   liblzfse = callPackage ../development/python-modules/liblzfse { inherit (pkgs) lzfse; };
