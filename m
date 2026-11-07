From: "Daniel Laing" <daniel@daniellaing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mailmerge: init at 2.3.0
Date: Sat, 07 Nov 2026 19:27:26 +0000
Message-ID: <584653.patch.44b795560360@nixpkgs.nixlore.dev>
In-Reply-To: <584653@nixpkgs.nixlore.dev>
References: <584653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584653/commits/44b79556036088d49f72de24ddade201b869d2da
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailmerge/package.nix         |  1 +
 .../python-modules/mailmerge/default.nix      | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ma/mailmerge/package.nix
 create mode 100644 pkgs/development/python-modules/mailmerge/default.nix

diff --git a/pkgs/by-name/ma/mailmerge/package.nix b/pkgs/by-name/ma/mailmerge/package.nix
new file mode 100644
index 000000000000..bd3e88f1caf8
--- /dev/null
+++ b/pkgs/by-name/ma/mailmerge/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication mailmerge
diff --git a/pkgs/development/python-modules/mailmerge/default.nix b/pkgs/development/python-modules/mailmerge/default.nix
new file mode 100644
index 000000000000..b133cbef56cf
--- /dev/null
+++ b/pkgs/development/python-modules/mailmerge/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonApplication,
+  fetchFromGitHub,
+  pythonImportsCheckHook,
+  pytestCheckHook,
+  setuptools,
+  click,
+  html5lib,
+  jinja2,
+  markdown,
+  freezegun,
+  pytest-mock,
+}:
+buildPythonApplication (finalAttrs: {
+  pname = "mailmerge";
+  version = "2.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "awdeorio";
+    repo = "mailmerge";
+    tag = finalAttrs.version;
+    hash = "sha256-gSfO61AwM4C1nOOA2C5pboeN4Wpjk8aJhx7sjSBqd8A=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    click
+    html5lib
+    jinja2
+    markdown
+  ];
+
+  preCheck = ''
+    export PATH="$PATH:$out/bin"
+  '';
+
+  nativeCheckInputs = [
+    pythonImportsCheckHook
+    pytestCheckHook
+    freezegun
+    pytest-mock
+  ];
+
+  pythonImportsCheck = [
+    "mailmerge"
+  ];
+
+  meta = {
+    description = "Command line mail merge tool";
+    homepage = "https://github.com/awdeorio/mailmerge";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ daniellaing ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebb6b0ca8d29..807178942e39 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10536,6 +10536,8 @@ self: super: with self; {
 
   mailmanclient = callPackage ../development/python-modules/mailmanclient { };
 
+  mailmerge = callPackage ../development/python-modules/mailmerge { };
+
   mailsuite = callPackage ../development/python-modules/mailsuite { };
 
   maison = callPackage ../development/python-modules/maison { };
