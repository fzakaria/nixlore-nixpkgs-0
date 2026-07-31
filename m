From: "Dennis Bogers" <dennis@bogers.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.zipfile-inflate64: init at 0.2
Date: Fri, 31 Jul 2026 01:10:29 +0000
Message-ID: <547607.patch.02442d1bcf48@nixpkgs.nixlore.dev>
In-Reply-To: <547607@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607/commits/02442d1bcf48fa985377070754b960c040594ef9
X-GitHub-Login: DenzoNL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5)
---
 .../zipfile-inflate64/default.nix             | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/zipfile-inflate64/default.nix

diff --git a/pkgs/development/python-modules/zipfile-inflate64/default.nix b/pkgs/development/python-modules/zipfile-inflate64/default.nix
new file mode 100644
index 000000000000..226bb91d26d0
--- /dev/null
+++ b/pkgs/development/python-modules/zipfile-inflate64/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromCodeberg,
+  setuptools,
+  setuptools-scm,
+  inflate64,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "zipfile-inflate64";
+  version = "0.2";
+  pyproject = true;
+
+  src = fetchFromCodeberg {
+    owner = "miurahr";
+    repo = "zipfile-inflate64";
+    tag = "v${finalAttrs.version}";
+    # test fixtures are stored in git-lfs
+    fetchLFS = true;
+    hash = "sha256-Q1nRi3Kcmy8seE+DpxkCGHtYSz7Hw1dQSZKxv1eltYg=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [ inflate64 ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "zipfile_inflate64" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Extract Enhanced Deflate ZIP archives with Python's zipfile API";
+    homepage = "https://codeberg.org/miurahr/zipfile-inflate64";
+    changelog = "https://zipfile-inflate64.readthedocs.io/en/latest/changelog.html";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ denzonl ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a1600b788f09..5680fd458124 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22643,6 +22643,8 @@ self: super: with self; {
 
   zinvolt = callPackage ../development/python-modules/zinvolt { };
 
+  zipfile-inflate64 = callPackage ../development/python-modules/zipfile-inflate64 { };
+
   zipfile2 = callPackage ../development/python-modules/zipfile2 { };
 
   zipp = callPackage ../development/python-modules/zipp { };
