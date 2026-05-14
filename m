From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.oxc.oxc-vscode: init at 1.55.0
Date: Thu, 14 May 2026 18:57:04 +0000
Message-ID: <520171.patch.4eadca769746@nixpkgs.nixlore.dev>
In-Reply-To: <520171@nixpkgs.nixlore.dev>
References: <520171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520171/commits/4eadca769746deabecb89ea4b15b59378a144fcc
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 +
 .../extensions/oxc.oxc-vscode/default.nix     | 39 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/oxc.oxc-vscode/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 18a76745d9b5..17c4c91a2cf9 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3707,6 +3707,8 @@ let
 
       oracle.oracle-java = callPackage ./oracle.oracle-java { };
 
+      oxc.oxc-vscode = callPackage ./oxc.oxc-vscode { };
+
       ph-hawkins.arc-plus = callPackage ./ph-hawkins.arc-plus { };
 
       phind.phind = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/oxc.oxc-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/oxc.oxc-vscode/default.nix
new file mode 100644
index 000000000000..78ec78385a86
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/oxc.oxc-vscode/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  vscode-utils,
+  jaq,
+  moreutils,
+  oxlint,
+  oxfmt,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    publisher = "oxc";
+    name = "oxc-vscode";
+    version = "1.55.0";
+    hash = "sha256-QAuN9Qe1AErcGIbbqsYYO6kikgaEiX0Y3ddnNhuOB6Q=";
+  };
+
+  nativeBuildInputs = [
+    jaq
+    moreutils
+  ];
+
+  postPatch = ''
+    jaq \
+      --arg oxlint "${lib.getExe oxlint}" \
+      --arg oxfmt "${lib.getExe oxfmt}" \
+      '
+        .contributes.configuration.properties."oxc.path.oxlint".default = $oxlint |
+        .contributes.configuration.properties."oxc.path.oxfmt".default = $oxfmt
+      ' package.json | sponge package.json
+  '';
+
+  meta = {
+    description = "Oxlint and Oxfmt editor integration";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=oxc.oxc-vscode";
+    homepage = "https://github.com/oxc-project/oxc-vscode";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.drupol ];
+  };
+}
