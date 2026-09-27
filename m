From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsp-devtools: init at 0.4.0
Date: Sun, 27 Sep 2026 18:05:23 +0000
Message-ID: <567580.patch.bb3dc32b4e29@nixpkgs.nixlore.dev>
In-Reply-To: <567580@nixpkgs.nixlore.dev>
References: <567580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567580/commits/bb3dc32b4e29a4abf5f691ce9dc2757a02252eaa
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/swyddfa/lsp-devtools

Assisted-by: nix-init
---
 pkgs/by-name/ls/lsp-devtools/package.nix | 55 ++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ls/lsp-devtools/package.nix

diff --git a/pkgs/by-name/ls/lsp-devtools/package.nix b/pkgs/by-name/ls/lsp-devtools/package.nix
new file mode 100644
index 000000000000..874f67f8b786
--- /dev/null
+++ b/pkgs/by-name/ls/lsp-devtools/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+let
+  versionTagPrefix = "lsp-devtools-v";
+in
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "lsp-devtools";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "swyddfa";
+    repo = "lsp-devtools";
+    tag = "${versionTagPrefix}${finalAttrs.version}";
+    hash = "sha256-HZJ73nubtPULxI/+De7Eagm4R55JIpDMIKJU6fGdQ2A=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/lib/lsp-devtools";
+
+  build-system = with python3Packages; [ hatchling ];
+
+  dependencies = with python3Packages; [
+    aiosqlite
+    platformdirs
+    pygls
+    stamina
+    textual
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex=${versionTagPrefix}(.+)"
+    ];
+  };
+
+  meta = {
+    description = "CLI utilities that help inspect and visualise the interactions between a language client and a server";
+    homepage = "https://lsp-devtools.readthedocs.io/en/latest/";
+    downloadPage = "https://github.com/swyddfa/lsp-devtools";
+    changelog = "https://github.com/swyddfa/lsp-devtools/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "lsp-devtools";
+    platforms = lib.platforms.all;
+  };
+})
