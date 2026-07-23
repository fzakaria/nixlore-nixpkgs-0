From: "Valentin Herrmann" <me@valentin-herrmann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyzhuyin: init at 0.0.3
Date: Thu, 23 Jul 2026 17:20:16 +0000
Message-ID: <544934.patch.35cd5d05a3dd@nixpkgs.nixlore.dev>
In-Reply-To: <544934@nixpkgs.nixlore.dev>
References: <544934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544934/commits/35cd5d05a3dd029b82707d7f828d12f8b8e453ac
X-GitHub-Login: vherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyzhuyin/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyzhuyin/default.nix

diff --git a/pkgs/development/python-modules/pyzhuyin/default.nix b/pkgs/development/python-modules/pyzhuyin/default.nix
new file mode 100644
index 000000000000..522d9595c434
--- /dev/null
+++ b/pkgs/development/python-modules/pyzhuyin/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  nix-update-script,
+  unittestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyzhuyin";
+  version = "0.0.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rku1999";
+    repo = "python-zhuyin";
+    rev = "82c31bb89871e7567853406471c5849a9c2034f1";
+    hash = "sha256-xFY3Eww1i3n+4oCD2ZEVBCLcGNaX8bC0wS6ayXsPpcY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "pyzhuyin"
+  ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Phonetic and Pinyin conversion tool";
+    homepage = "https://pypi.org/project/pyzhuyin";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vherrmann ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b0154130a67..c98ab175e867 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16490,6 +16490,8 @@ self: super: with self; {
 
   pyzerproc = callPackage ../development/python-modules/pyzerproc { };
 
+  pyzhuyin = callPackage ../development/python-modules/pyzhuyin { };
+
   pyzipper = callPackage ../development/python-modules/pyzipper { };
 
   pyzmq = callPackage ../development/python-modules/pyzmq { };
