From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.conformer: init at 0.3.2
Date: Fri, 21 Aug 2026 02:33:03 +0000
Message-ID: <554903.patch.34537c47b170@nixpkgs.nixlore.dev>
In-Reply-To: <554903@nixpkgs.nixlore.dev>
References: <554903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554903/commits/34537c47b17077c46212f02ee9d858dabc1c008d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/conformer/default.nix      | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/conformer/default.nix

diff --git a/pkgs/development/python-modules/conformer/default.nix b/pkgs/development/python-modules/conformer/default.nix
new file mode 100644
index 000000000000..cbf32fb8adb9
--- /dev/null
+++ b/pkgs/development/python-modules/conformer/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  einops,
+  fetchFromGitHub,
+  setuptools,
+  torch,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "conformer";
+  version = "0.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "lucidrains";
+    repo = "conformer";
+    tag = finalAttrs.version;
+    hash = "sha256-ibHlDFgWm9iW2VOYMrXssPPW2jNqnjqKo3B6wrc7cmM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    einops
+    torch
+  ];
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "conformer" ];
+
+  meta = {
+    description = "Convolutional module from the Conformer paper";
+    homepage = "https://github.com/lucidrains/conformer";
+    changelog = "https://github.com/lucidrains/conformer/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0492a6bbc13a..e7996585d833 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3579,6 +3579,8 @@ self: super: with self; {
 
   confluent-kafka = callPackage ../development/python-modules/confluent-kafka { };
 
+  conformer = callPackage ../development/python-modules/conformer { };
+
   confusable-homoglyphs = callPackage ../development/python-modules/confusable-homoglyphs { };
 
   confuse = callPackage ../development/python-modules/confuse { };
