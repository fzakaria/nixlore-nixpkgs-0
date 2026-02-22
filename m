From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3.pkgs.fastlite: init at 0.2.4
Date: Sun, 22 Feb 2026 22:37:59 +0000
Message-ID: <493151.patch.ee78da9d9987@nixpkgs.nixlore.dev>
In-Reply-To: <493151@nixpkgs.nixlore.dev>
References: <493151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493151/commits/ee78da9d9987c766e88f29d29f46f812ffeb9dfc
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastlite/default.nix       | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastlite/default.nix

diff --git a/pkgs/development/python-modules/fastlite/default.nix b/pkgs/development/python-modules/fastlite/default.nix
new file mode 100644
index 000000000000..c1c9efde7f3e
--- /dev/null
+++ b/pkgs/development/python-modules/fastlite/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  fastcore,
+  apswutils,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fastlite";
+  version = "0.2.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AnswerDotAI";
+    repo = "fastlite";
+    tag = finalAttrs.version;
+    hash = "sha256-q2eGP/GRWqgbvWOVuLch33VkYbedeDRsxsnN+xsevPI=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    fastcore
+    apswutils
+  ];
+
+  # No tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "fastlite"
+  ];
+
+  meta = {
+    description = "A bit of extra usability for sqlite";
+    homepage = "https://github.com/AnswerDotAI/fastlite";
+    changelog = "https://github.com/AnswerDotAI/fastlite/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6da6e9d647c9..82d942b5b971 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5357,6 +5357,8 @@ self: super: with self; {
 
   fastjsonschema = callPackage ../development/python-modules/fastjsonschema { };
 
+  fastlite = callPackage ../development/python-modules/fastlite { };
+
   fastmcp = callPackage ../development/python-modules/fastmcp { };
 
   fastmri = callPackage ../development/python-modules/fastmri { };
