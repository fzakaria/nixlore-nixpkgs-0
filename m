From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gigawork: init at 1.4.3
Date: Fri, 06 Mar 2026 13:54:38 +0000
Message-ID: <497229.patch.8efa532ede76@nixpkgs.nixlore.dev>
In-Reply-To: <497229@nixpkgs.nixlore.dev>
References: <497229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497229/commits/8efa532ede76f18a814358f9f3ae46eeb9112090
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gigawork/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/gi/gigawork/package.nix

diff --git a/pkgs/by-name/gi/gigawork/package.nix b/pkgs/by-name/gi/gigawork/package.nix
new file mode 100644
index 000000000000..fdffd9035ec7
--- /dev/null
+++ b/pkgs/by-name/gi/gigawork/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "gigawork";
+  version = "1.4.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sgl-umons";
+    repo = "gigawork";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CBm3YW3DODui5tAVIOqYhuijrAVo4+H2jLz/u/BGVlc=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    click
+    gitpython
+    jsonschema
+    ruamel-yaml
+  ];
+
+  pythonRelaxDeps = true;
+
+  pythonImportsCheck = [
+    "gigawork"
+  ];
+
+  meta = {
+    description = "An automated tool for extracting GitHub Actions' workflows from Git repositories written in Python";
+    homepage = "https://github.com/sgl-umons/gigawork";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "gigawork";
+  };
+})
