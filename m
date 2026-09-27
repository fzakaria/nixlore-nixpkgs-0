From: "Dennis Bogers" <dennis@bogers.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.zipfile-inflate64: init at 0.2
Date: Sun, 27 Sep 2026 18:06:57 +0000
Message-ID: <567581.patch.5318942821f7@nixpkgs.nixlore.dev>
In-Reply-To: <567581@nixpkgs.nixlore.dev>
References: <567581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567581/commits/5318942821f7b982221debaaaa9451841a04cf3d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5)
(cherry picked from commit 02442d1bcf48fa985377070754b960c040594ef9)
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
index 4fbdc468b60e..066c20a86c59 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21947,6 +21947,8 @@ self: super: with self; {
 
   zinvolt = callPackage ../development/python-modules/zinvolt { };
 
+  zipfile-inflate64 = callPackage ../development/python-modules/zipfile-inflate64 { };
+
   zipfile2 = callPackage ../development/python-modules/zipfile2 { };
 
   zipp = callPackage ../development/python-modules/zipp { };
