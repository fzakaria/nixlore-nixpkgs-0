From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.autobean-refactor: init at 0.3.1
Date: Mon, 13 Jul 2026 14:56:33 +0000
Message-ID: <541485.patch.015a25bf9b1c@nixpkgs.nixlore.dev>
In-Reply-To: <541485@nixpkgs.nixlore.dev>
References: <541485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541485/commits/015a25bf9b1c68222fa46bd8d993b9fa7fbecd9c
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../autobean-refactor/default.nix             | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/autobean-refactor/default.nix

diff --git a/pkgs/development/python-modules/autobean-refactor/default.nix b/pkgs/development/python-modules/autobean-refactor/default.nix
new file mode 100644
index 000000000000..2ed76faff0a1
--- /dev/null
+++ b/pkgs/development/python-modules/autobean-refactor/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  lark,
+  mako,
+  nix-update-script,
+  pdm-backend,
+  pytest-benchmark,
+  pytest-cov-stub,
+  pytestCheckHook,
+  stringcase,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "autobean-refactor";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SEIAROTg";
+    repo = "autobean-refactor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VNqyr46yqOs5ynEfpD/FJKRljEpb9emqyNlL+w8jGmo=";
+  };
+
+  build-system = [
+    pdm-backend
+  ];
+
+  dependencies = [
+    lark
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    mako
+    pytest-benchmark
+    pytest-cov-stub
+    pytestCheckHook
+    stringcase
+  ];
+
+  pythonImportsCheck = [ "autobean_refactor" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://autobean-refactor.readthedocs.io";
+    description = "Ergonomic and losess beancount manipulation library";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ambroisie ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78a390a9fdd2..ed3ef8f31100 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1603,6 +1603,8 @@ self: super: with self; {
 
   autobean = callPackage ../development/python-modules/autobean { };
 
+  autobean-refactor = callPackage ../development/python-modules/autobean-refactor { };
+
   autocommand = callPackage ../development/python-modules/autocommand { };
 
   autodocsumm = callPackage ../development/python-modules/autodocsumm { };
