From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfalyzer: init at 1.19.6
Date: Sun, 26 Jul 2026 14:52:56 +0000
Message-ID: <545980.patch.e0b3ed1e6127@nixpkgs.nixlore.dev>
In-Reply-To: <545980@nixpkgs.nixlore.dev>
References: <545980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545980/commits/e0b3ed1e61270170960ca457e2f04d46a80c913d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to analyze PDFs with colors

https://github.com/michelcrypt4d4mus/pdfalyzer
---
 pkgs/by-name/pd/pdfalyzer/package.nix | 54 +++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/pd/pdfalyzer/package.nix

diff --git a/pkgs/by-name/pd/pdfalyzer/package.nix b/pkgs/by-name/pd/pdfalyzer/package.nix
new file mode 100644
index 000000000000..1c98d2a0b5a5
--- /dev/null
+++ b/pkgs/by-name/pd/pdfalyzer/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  pkgs,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "pdfalyzer";
+  version = "1.19.6";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "michelcrypt4d4mus";
+    repo = "pdfalyzer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pwDQtyMSbqn/DMwR+9nTnpy8X4KmjEN+HVZf1F+MYt4=";
+  };
+
+  pythonRelaxDeps = [ "pypdf" ];
+
+  build-system = with python3Packages; [ poetry-core ];
+
+  dependencies = with python3Packages; [
+    anytree
+    cairosvg
+    cryptography
+    numpy
+    pkgs.yaralyzer
+    pymupdf
+    pypdf
+    pytesseract
+    requests
+  ];
+
+  pythonImportsCheck = [ "pdfalyzer" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to analyze PDFs with colors";
+    homepage = "https://github.com/michelcrypt4d4mus/pdfalyzer";
+    changelog = "https://github.com/michelcrypt4d4mus/pdfalyzer/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [
+      gpl3Only
+      gpl3Plus
+    ];
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pdfalyzer";
+  };
+})
