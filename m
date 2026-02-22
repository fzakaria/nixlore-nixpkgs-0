From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3.pkgs.apswutils: init at 0.1.2
Date: Sun, 22 Feb 2026 22:37:58 +0000
Message-ID: <493151.patch.8cbd3c8772ac@nixpkgs.nixlore.dev>
In-Reply-To: <493151@nixpkgs.nixlore.dev>
References: <493151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493151/commits/8cbd3c8772ac7bb68accf23934bd167faf93c123
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apswutils/default.nix      | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/apswutils/default.nix

diff --git a/pkgs/development/python-modules/apswutils/default.nix b/pkgs/development/python-modules/apswutils/default.nix
new file mode 100644
index 000000000000..035a74132ab5
--- /dev/null
+++ b/pkgs/development/python-modules/apswutils/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  apsw,
+  fastcore,
+
+  # tests
+  pytestCheckHook,
+  hypothesis,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "apswutils";
+  version = "0.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AnswerDotAI";
+    repo = "apswutils";
+    tag = finalAttrs.version;
+    hash = "sha256-lqtgjQ4nhmcf52mFeXdFxvd8WNsDDR9PEeWAncBX46g=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    apsw
+    fastcore
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    hypothesis
+  ];
+
+  pythonImportsCheck = [
+    "apswutils"
+  ];
+
+  meta = {
+    description = "A fork of sqlite-minutils for apsw";
+    homepage = "https://github.com/AnswerDotAI/apswutils";
+    changelog = "https://github.com/AnswerDotAI/apswutils/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6b0982194de2..6da6e9d647c9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -880,6 +880,8 @@ self: super: with self; {
 
   apsw = callPackage ../development/python-modules/apsw { };
 
+  apswutils = callPackage ../development/python-modules/apswutils { };
+
   apsystems-ez1 = callPackage ../development/python-modules/apsystems-ez1 { };
 
   apt-repo = callPackage ../development/python-modules/apt-repo { };
