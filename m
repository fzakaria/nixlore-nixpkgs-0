From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snmpen: init at 1.1.0
Date: Thu, 09 Apr 2026 00:12:06 +0000
Message-ID: <508123.patch.1e9b5d08569c@nixpkgs.nixlore.dev>
In-Reply-To: <508123@nixpkgs.nixlore.dev>
References: <508123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508123/commits/1e9b5d08569cce793f59f9e24a542fad9b2622a9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SNMP Enumeration tool

https://github.com/fabaff/snmpen
---
 pkgs/by-name/sn/snmpen/package.nix | 47 ++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/sn/snmpen/package.nix

diff --git a/pkgs/by-name/sn/snmpen/package.nix b/pkgs/by-name/sn/snmpen/package.nix
new file mode 100644
index 000000000000..e97f1acec472
--- /dev/null
+++ b/pkgs/by-name/sn/snmpen/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  versionCheckHook,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "snmpen";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fabaff";
+    repo = "snmpen";
+    tag = finalAttrs.version;
+    hash = "sha256-PH1kUnDOiiE7ouEkhd1+TuIBziB2uxCVnmiEkCgQma0=";
+  };
+
+  build-system = with python3.pkgs; [ hatchling ];
+
+  dependencies = with python3.pkgs; [
+    humanize
+    pysnmp
+    rich
+  ];
+
+  nativeBuildInputs = with python3.pkgs; [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  pythonImportsCheck = [ "snmpen" ];
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "SNMP Enumeration tool";
+    homepage = "https://github.com/fabaff/snmpen";
+    changelog = "https://github.com/fabaff/snmpen/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "snmpen";
+  };
+})
