From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] python3Packages.apple-compress: init at 0.2.3
Date: Mon, 13 Oct 2025 03:47:46 +0000
Message-ID: <451546.patch.4a1f4e918634@nixpkgs.nixlore.dev>
In-Reply-To: <451546@nixpkgs.nixlore.dev>
References: <451546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451546/commits/4a1f4e9186345b1377410da63316092162db4807
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apple-compress/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/apple-compress/default.nix

diff --git a/pkgs/development/python-modules/apple-compress/default.nix b/pkgs/development/python-modules/apple-compress/default.nix
new file mode 100644
index 000000000000..6f1f074a639e
--- /dev/null
+++ b/pkgs/development/python-modules/apple-compress/default.nix
@@ -0,0 +1,43 @@
+{
+  buildPythonPackage,
+  click,
+  fetchFromGitHub,
+  lib,
+  loguru,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "apple-compress";
+  version = "0.2.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "m1stadev";
+    repo = "apple-compress";
+    tag = "v${version}";
+    hash = "sha256-uM5HFkhvzAIfdAglPUvJfckngjUPSZqydyVcPcdtyfs=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    click
+    loguru
+  ];
+
+  pythonImportsCheck = [ "apple_compress" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/m1stadev/apple-compress/releases/tag/${src.tag}";
+    description = "Python bindings for Apple's libcompression";
+    homepage = "https://github.com/m1stadev/apple-compress";
+    license = lib.licenses.mit;
+    mainProgram = "acompress";
+    maintainers = [ lib.maintainers.dotlambda ];
+    platforms = lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc164b007b27..49c8ac2a2b74 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -801,6 +801,8 @@ self: super: with self; {
 
   appium-python-client = callPackage ../development/python-modules/appium-python-client { };
 
+  apple-compress = callPackage ../development/python-modules/apple-compress { };
+
   apple-weatherkit = callPackage ../development/python-modules/apple-weatherkit { };
 
   applicationinsights = callPackage ../development/python-modules/applicationinsights { };
