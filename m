From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.pyasn1-alt-modules: init at 0.4.10
Date: Mon, 24 Aug 2026 09:34:31 +0000
Message-ID: <556004.patch.681b64beb5e8@nixpkgs.nixlore.dev>
In-Reply-To: <556004@nixpkgs.nixlore.dev>
References: <556004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556004/commits/681b64beb5e878fb0cbf9c635256a23d9ac90a2e
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative ASN.1 modules for pyasn1

https://github.com/russhousley/pyasn1-alt-modules
---
 .../pyasn1-alt-modules/default.nix            | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyasn1-alt-modules/default.nix

diff --git a/pkgs/development/python-modules/pyasn1-alt-modules/default.nix b/pkgs/development/python-modules/pyasn1-alt-modules/default.nix
new file mode 100644
index 000000000000..11b22d7eb0d0
--- /dev/null
+++ b/pkgs/development/python-modules/pyasn1-alt-modules/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  pyasn1,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyasn1-alt-modules";
+  version = "0.4.10";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "russhousley";
+    repo = "pyasn1-alt-modules";
+    tag = finalAttrs.version;
+    hash = "sha256-LOD7gXv+CagAR8qzmkKEWtVFd1zZdpyC++xoU1P3HaY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pyasn1 ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pyasn1_alt_modules" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Alternative ASN.1 modules for pyasn1";
+    homepage = "https://github.com/russhousley/pyasn1-alt-modules";
+    changelog = "https://github.com/russhousley/pyasn1-alt-modules/blob/${finalAttrs.src.rev}/CHANGES.txt";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7866ac047f7b..1eeb9a2da97d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14393,6 +14393,8 @@ self: super: with self; {
 
   pyasn1 = callPackage ../development/python-modules/pyasn1 { };
 
+  pyasn1-alt-modules = callPackage ../development/python-modules/pyasn1-alt-modules { };
+
   pyasn1-modules = callPackage ../development/python-modules/pyasn1-modules { };
 
   pyasuswrt = callPackage ../development/python-modules/pyasuswrt { };
