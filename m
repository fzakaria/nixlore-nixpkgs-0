From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] python3Packages.pykdebugparser: init at 1.2.7
Date: Mon, 13 Oct 2025 03:47:55 +0000
Message-ID: <451546.patch.1215f612c0c0@nixpkgs.nixlore.dev>
In-Reply-To: <451546@nixpkgs.nixlore.dev>
References: <451546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451546/commits/1215f612c0c002ba56b041abe7654230b2097615
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pykdebugparser/default.nix | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/pykdebugparser/default.nix

diff --git a/pkgs/development/python-modules/pykdebugparser/default.nix b/pkgs/development/python-modules/pykdebugparser/default.nix
new file mode 100644
index 000000000000..d4bf97311283
--- /dev/null
+++ b/pkgs/development/python-modules/pykdebugparser/default.nix
@@ -0,0 +1,48 @@
+{
+  buildPythonPackage,
+  click,
+  construct,
+  fetchFromGitHub,
+  lib,
+  pygments,
+  pytestCheckHook,
+  setuptools,
+  termcolor,
+}:
+
+buildPythonPackage rec {
+  pname = "pykdebugparser";
+  version = "1.2.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "matan1008";
+    repo = "pykdebugparser";
+    tag = "v${version}";
+    hash = "sha256-V6WyFsPcjiBUJ+Amc3xk0GwdHzwakRizB/dPnSXT6vo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    click
+    construct
+    pygments
+    termcolor
+  ];
+
+  pythonImportsCheck = [ "pykdebugparser" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/matan1008/pykdebugparser/releases/tag/${src.tag}";
+    description = "Kdebug events and ktraces parser";
+    homepage = "https://github.com/matan1008/pykdebugparser";
+    license = lib.licenses.mit;
+    mainProgram = "pykdebugparser";
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ea155a9fb524..c40a52edff36 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13339,6 +13339,8 @@ self: super: with self; {
 
   pykcs11 = callPackage ../development/python-modules/pykcs11 { };
 
+  pykdebugparser = callPackage ../development/python-modules/pykdebugparser { };
+
   pykdl = callPackage ../development/python-modules/pykdl { };
 
   pykdtree = callPackage ../development/python-modules/pykdtree {
