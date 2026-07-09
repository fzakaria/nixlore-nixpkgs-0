From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] entangled: init at 2.4.3
Date: Thu, 09 Jul 2026 16:22:05 +0000
Message-ID: <540045.patch.577025364eb3@nixpkgs.nixlore.dev>
In-Reply-To: <540045@nixpkgs.nixlore.dev>
References: <540045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540045/commits/577025364eb35b9b992de97dad63d1711dc80831
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/entangled/package.nix | 59 +++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/en/entangled/package.nix

diff --git a/pkgs/by-name/en/entangled/package.nix b/pkgs/by-name/en/entangled/package.nix
new file mode 100644
index 000000000000..a13a89e24f1f
--- /dev/null
+++ b/pkgs/by-name/en/entangled/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  git,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "entangled";
+  version = "2.4.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "entangled";
+    repo = "entangled.py";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ORUjjoxHRseupuB7K/BO8xBEgn3hTbkGuUp2VTP6PLs=";
+  };
+
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies = with python3Packages; [
+    brei
+    click
+    copier
+    filelock
+    msgspec
+    pyyaml
+    repl-session
+    rich
+    rich-argparse
+    rich-click
+    tomlkit
+    typeguard
+    watchfiles
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    python3Packages.pytest-timeout
+    git
+  ];
+
+  pythonRelaxDeps = [
+    "filelock"
+    "rich"
+    "tomlkit"
+  ];
+
+  meta = {
+    description = "Python port of Entangled";
+    homepage = "https://github.com/entangled/entangled.py";
+    changelog = "https://github.com/entangled/entangled.py/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mjm ];
+    mainProgram = "entangled";
+  };
+})
