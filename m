From: "YeFaDa" <yezhidezhangh@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ww-manager: init at 2.1.12
Date: Tue, 11 Aug 2026 16:17:41 +0000
Message-ID: <551550.patch.7bf5024fd857@nixpkgs.nixlore.dev>
In-Reply-To: <551550@nixpkgs.nixlore.dev>
References: <551550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551550/commits/7bf5024fd857357c89be7e1c0b2a62a5882bb122
X-GitHub-Login: YeFaDa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added ww-manager package, a CLI tool for Wuthering Waves game management.

Assisted-by: DeepSeek (chat.deepseek.com) for initial research on Python packaging syntax; final code manually written and verified.
---
 .../python-modules/ww-manager/default.nix     | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/ww-manager/default.nix

diff --git a/pkgs/development/python-modules/ww-manager/default.nix b/pkgs/development/python-modules/ww-manager/default.nix
new file mode 100644
index 000000000000..72891705d870
--- /dev/null
+++ b/pkgs/development/python-modules/ww-manager/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  typer,
+  certifi,
+  rich,
+  typing-extensions,
+  pythonOlder,
+  testers,
+}:
+
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "ww-manager";
+  version = "2.1.12";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "timetetng";
+    repo = "wutheringwaves-cli-manager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1BYcPAzsFVUHXHqPKOLrQwTEJcX4OIxAkJDMN3BNS3M=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    certifi
+    rich
+    typer
+    typing-extensions
+  ];
+
+  # upstream ships no tests
+  doCheck = false;
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "ww --version";
+  };
+
+  pythonImportsCheck = [
+    "ww_manager"
+  ];
+
+  meta = {
+    description = "Wuthering Waves CLI Manager";
+    homepage = "https://github.com/timetetng/wutheringwaves-cli-manager";
+    changelog = "https://github.com/timetetng/wutheringwaves-cli-manager/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.yefada ];
+    mainProgram = "ww";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08435f876070..33a02635140f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10964,4 +10964,6 @@ with pkgs;
   };
 
   feishin-web = feishin.override { webVersion = true; };
+
+  ww-manager = python3Packages.toPythonApplication python3Packages.ww-manager;
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index befd954b2254..d86648e0cebc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22379,6 +22379,8 @@ self: super: with self; {
 
   wurlitzer = callPackage ../development/python-modules/wurlitzer { };
 
+  ww-manager = callPackage ../development/python-modules/ww-manager { };
+
   wxpython = callPackage ../development/python-modules/wxpython/4.2.nix {
     wxGTK = pkgs.wxwidgets_3_2.override { withWebKit = true; };
   };
