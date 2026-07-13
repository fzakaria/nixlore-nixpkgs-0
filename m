From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] {python3Packages.,}autobean-format: init at 0.1.8
Date: Mon, 13 Jul 2026 14:56:34 +0000
Message-ID: <541485.patch.a1ed61b57cf2@nixpkgs.nixlore.dev>
In-Reply-To: <541485@nixpkgs.nixlore.dev>
References: <541485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541485/commits/a1ed61b57cf277d50af0bf74f128e1dddab0041a
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autobean-format/package.nix   |  1 +
 .../autobean-format/default.nix               | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/au/autobean-format/package.nix
 create mode 100644 pkgs/development/python-modules/autobean-format/default.nix

diff --git a/pkgs/by-name/au/autobean-format/package.nix b/pkgs/by-name/au/autobean-format/package.nix
new file mode 100644
index 000000000000..51cc09a1a812
--- /dev/null
+++ b/pkgs/by-name/au/autobean-format/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.autobean-format
diff --git a/pkgs/development/python-modules/autobean-format/default.nix b/pkgs/development/python-modules/autobean-format/default.nix
new file mode 100644
index 000000000000..64835cdd9bb8
--- /dev/null
+++ b/pkgs/development/python-modules/autobean-format/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  autobean-refactor,
+  nix-update-script,
+  pdm-backend,
+  pytest-cov-stub,
+  pytestCheckHook,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "autobean-format";
+  version = "0.1.8";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "SEIAROTg";
+    repo = "autobean-format";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NeuGCUS/7ZS5GnvtAwlbAWU7PY7FBNwwA6uoANMXnlg=";
+  };
+
+  patches = [
+    # Fix for https://github.com/SEIAROTg/autobean-format/issues/15 not yet released
+    (fetchpatch {
+      name = "support-multi-semi-colon-in-block-comments.patch";
+      url = "https://github.com/SEIAROTg/autobean-format/commit/545fbb8ba4b29622f0716919b8798f435bbf414c.patch";
+      hash = "sha256-Qdud7CH/FQ1pVAXmgXcRWsrPmg3w1fT2q+1Td12aIuU=";
+    })
+    # Fix for https://github.com/SEIAROTg/autobean-format/issues/16 not yet released
+    (fetchpatch {
+      name = "accept-ignored-lines-as-compartment-separator.patch";
+      url = "https://github.com/SEIAROTg/autobean-format/commit/e73c0159b4d0cdc8ea219565c7da2f5fbe97ead6.patch";
+      hash = "sha256-sYaCUQPR1Own31oY/aFTb7v4lEsgEi/zb4Wg18cBCmA=";
+    })
+  ];
+
+  build-system = [
+    pdm-backend
+  ];
+
+  dependencies = [
+    autobean-refactor
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "autobean_format" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/SEIAROTg/autobean-format";
+    description = "Yet another formatter for beancount";
+    mainProgram = "autobean-format";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ambroisie ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed3ef8f31100..ef9b1dba2779 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1603,6 +1603,8 @@ self: super: with self; {
 
   autobean = callPackage ../development/python-modules/autobean { };
 
+  autobean-format = callPackage ../development/python-modules/autobean-format { };
+
   autobean-refactor = callPackage ../development/python-modules/autobean-refactor { };
 
   autocommand = callPackage ../development/python-modules/autocommand { };
