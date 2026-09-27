From: "Dennis Bogers" <dennis@bogers.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.strsimpy: init at 0.2.1
Date: Sun, 27 Sep 2026 18:06:56 +0000
Message-ID: <567581.patch.33ddeb94be12@nixpkgs.nixlore.dev>
In-Reply-To: <567581@nixpkgs.nixlore.dev>
References: <567581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567581/commits/33ddeb94be124c3a5fcc0492060fa1df031a9eb3
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5)
(cherry picked from commit 568ea2997a5ae873eda8164cb2029a1e7477bf10)
---
 .../python-modules/strsimpy/default.nix       | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/strsimpy/default.nix

diff --git a/pkgs/development/python-modules/strsimpy/default.nix b/pkgs/development/python-modules/strsimpy/default.nix
new file mode 100644
index 000000000000..2e4f06ccb44e
--- /dev/null
+++ b/pkgs/development/python-modules/strsimpy/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "strsimpy";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-CELrV/evhsiCpZobyHIewlgKJn5WP9BQPO0pcgQDcsk=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # uses unittest assertion aliases removed in python 3.12
+  disabledTests = [ "testSIFT4" ];
+
+  pythonImportsCheck = [ "strsimpy" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "String similarity and distance measures library";
+    homepage = "https://github.com/luozhouyang/python-string-similarity";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ denzonl ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 08c4db1dccb7..4fbdc468b60e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19020,6 +19020,8 @@ self: super: with self; {
 
   strpdatetime = callPackage ../development/python-modules/strpdatetime { };
 
+  strsimpy = callPackage ../development/python-modules/strsimpy { };
+
   structlog = callPackage ../development/python-modules/structlog { };
 
   stubserver = callPackage ../development/python-modules/stubserver { };
