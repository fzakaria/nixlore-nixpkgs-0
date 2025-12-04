From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.emoji-country-flag: init at 2.1.0
Date: Thu, 04 Dec 2025 13:21:22 +0000
Message-ID: <467828.patch.1fb748557e39@nixpkgs.nixlore.dev>
In-Reply-To: <467828@nixpkgs.nixlore.dev>
References: <467828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467828/commits/1fb748557e39243adc88cf8b1cec359b983710d7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: SkohTV <contact@skoh.dev>
(cherry picked from commit c6709ff3984de921ed19dcbe257a64c8fc51f2b7)
---
 .../emoji-country-flag/default.nix            | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/emoji-country-flag/default.nix

diff --git a/pkgs/development/python-modules/emoji-country-flag/default.nix b/pkgs/development/python-modules/emoji-country-flag/default.nix
new file mode 100644
index 000000000000..cd7817e3caa8
--- /dev/null
+++ b/pkgs/development/python-modules/emoji-country-flag/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+  pytestCheckHook,
+  emoji,
+}:
+
+buildPythonPackage rec {
+  pname = "emoji-country-flag";
+  version = "2.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "cvzi";
+    repo = "flag";
+    tag = "v${version}";
+    hash = "sha256-Te3RJ+rHkr3q93C7hLE5xCZz91QC2IsFR0FluVEJOv4=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    emoji
+  ];
+
+  pythonImportsCheck = [ "flag" ];
+
+  meta = {
+    description = "Flag emoji from country codes for Python";
+    homepage = "https://github.com/cvzi/flag";
+    changelog = "https://github.com/cvzi/flag/releases/tag/v${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      skohtv
+      aleksana
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 50012730c120..cc1b68251476 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4811,6 +4811,8 @@ self: super: with self; {
 
   emoji = callPackage ../development/python-modules/emoji { };
 
+  emoji-country-flag = callPackage ../development/python-modules/emoji-country-flag { };
+
   emojis = callPackage ../development/python-modules/emojis { };
 
   empty-files = callPackage ../development/python-modules/empty-files { };
