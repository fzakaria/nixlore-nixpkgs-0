From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beangrep: init at 0.7.0
Date: Sun, 18 Oct 2026 08:40:34 +0000
Message-ID: <575531.patch.220dbfefd288@nixpkgs.nixlore.dev>
In-Reply-To: <575531@nixpkgs.nixlore.dev>
References: <575531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575531/commits/220dbfefd2880f5ad70a6ffe35b677fb2cb33312
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beangrep/package.nix | 48 ++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/be/beangrep/package.nix

diff --git a/pkgs/by-name/be/beangrep/package.nix b/pkgs/by-name/be/beangrep/package.nix
new file mode 100644
index 000000000000..98d25ebf1217
--- /dev/null
+++ b/pkgs/by-name/be/beangrep/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "beangrep";
+  version = "0.7.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "zacchiro";
+    repo = "beangrep";
+    tag = finalAttrs.version;
+    hash = "sha256-hYvjCJguWcvn4VEbfWpa3uWhxynB88ec2rXY3x2YGYQ=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    beancount
+    click
+  ];
+
+  pythonImportsCheck = [
+    "beangrep"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "grep-like filter for Beancount";
+    homepage = "https://github.com/zacchiro/beangrep";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "bean-grep";
+  };
+})
