From: "Alexis Williams" <alexis@typedr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.meta-memcache: init at 2.0.2
Date: Sat, 18 Oct 2025 00:55:34 +0000
Message-ID: <453090.patch.4e8718ce21d8@nixpkgs.nixlore.dev>
In-Reply-To: <453090@nixpkgs.nixlore.dev>
References: <453090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453090/commits/4e8718ce21d83460b49a7dd4baeb6741c60425ba
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meta-memcache/default.nix  | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/meta-memcache/default.nix

diff --git a/pkgs/development/python-modules/meta-memcache/default.nix b/pkgs/development/python-modules/meta-memcache/default.nix
new file mode 100644
index 000000000000..1685d7603850
--- /dev/null
+++ b/pkgs/development/python-modules/meta-memcache/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  pytestCheckHook,
+  fetchFromGitHub,
+  setuptools,
+  marisa-trie,
+  meta-memcache-socket,
+  prometheus-client,
+  pytest-mock,
+  uhashring,
+  zstandard,
+}:
+buildPythonPackage rec {
+  pname = "meta-memcache";
+  version = "2.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "RevenueCat";
+    repo = "meta-memcache-py";
+    tag = "v2.0.2";
+    hash = "sha256-cgtifhEHm3XJ0teEmHk26MXhttOiydRApAAu2cMxffI=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    marisa-trie
+    meta-memcache-socket
+    uhashring
+    zstandard
+  ];
+
+  optional-dependencies = {
+    metrics = [
+      prometheus-client
+    ];
+  };
+
+  pythonImportsCheck = [
+    "meta_memcache"
+  ];
+
+  nativeCheckInputs = [
+    prometheus-client
+    pytestCheckHook
+    pytest-mock
+  ];
+
+  meta = {
+    description = "Modern, pure python, memcache client with support for new meta commands";
+    homepage = "https://github.com/RevenueCat/meta-memcache-py";
+    changelog = "https://github.com/RevenueCat/meta-memcache-py/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ typedrat ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62c3c297d03d..28b7ccfa3001 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9278,6 +9278,8 @@ self: super: with self; {
 
   messagebird = callPackage ../development/python-modules/messagebird { };
 
+  meta-memcache = callPackage ../development/python-modules/meta-memcache { };
+
   meta-memcache-socket = callPackage ../development/python-modules/meta-memcache-socket { };
 
   metaflow = callPackage ../development/python-modules/metaflow { };
