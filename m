From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.xopen: init at 2.0.2
Date: Thu, 20 Nov 2025 21:06:21 +0000
Message-ID: <463556.patch.1c3ef2e411e8@nixpkgs.nixlore.dev>
In-Reply-To: <463556@nixpkgs.nixlore.dev>
References: <463556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463556/commits/1c3ef2e411e8e46c70a324397d11d5337045d7a0
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xopen/default.nix          | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/xopen/default.nix

diff --git a/pkgs/development/python-modules/xopen/default.nix b/pkgs/development/python-modules/xopen/default.nix
new file mode 100644
index 000000000000..d0c7db1aed61
--- /dev/null
+++ b/pkgs/development/python-modules/xopen/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # deps
+  isal,
+  zlib-ng,
+
+  # tests
+  pytestCheckHook,
+  pytest-timeout,
+
+  # update
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "xopen";
+  version = "2.0.2";
+  pyproject = true;
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  src = fetchFromGitHub {
+    owner = "pycompression";
+    repo = "xopen";
+    tag = "v${version}";
+    hash = "sha256-E2OggeShagKzRD4Aa7pk90CDD1QBqZvSd+q7xHldI/U=";
+  };
+
+  dependencies = [
+    isal
+    zlib-ng
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-timeout
+  ];
+
+  pythonImportsCheck = [ "xopen" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open compressed files transparently";
+    homepage = "https://github.com/pycompression/xopen";
+    downloadPage = "https://github.com/pycompression/xopen/tags";
+    changelog = "https://github.com/pycompression/xopen#changelog";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.kupac ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d08f34e023de..98048c78aa38 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21319,6 +21319,8 @@ self: super: with self; {
 
   xonsh = callPackage ../by-name/xo/xonsh/unwrapped.nix { };
 
+  xopen = callPackage ../development/python-modules/xopen { };
+
   xpath-expressions = callPackage ../development/python-modules/xpath-expressions { };
 
   xpybutil = callPackage ../development/python-modules/xpybutil { };
