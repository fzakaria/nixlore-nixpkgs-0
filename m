From: "fire833" <kttpsy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.google.selinux-policy-languages: init at 0.1.0
Date: Sun, 29 Nov 2026 22:05:28 +0000
Message-ID: <595253.patch.74cecb935147@nixpkgs.nixlore.dev>
In-Reply-To: <595253@nixpkgs.nixlore.dev>
References: <595253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595253/commits/74cecb93514797fbe276a7c8c7bb108ea776b129
X-GitHub-Login: fire833
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/google/selinux-policy-languages/blob/HEAD/CHANGELOG.md
---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../default.nix                               | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/google.selinux-policy-languages/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 231ec6797ded..7aa6c7ed5cc4 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2082,6 +2082,8 @@ let
 
       Google.gemini-cli-vscode-ide-companion = callPackage ./Google.gemini-cli-vscode-ide-companion { };
 
+      google.selinux-policy-languages = callPackage ./google.selinux-policy-languages { };
+
       gplane.wasm-language-tools = callPackage ./gplane.wasm-language-tools { };
 
       grafana.grafana-alloy = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/google.selinux-policy-languages/default.nix b/pkgs/applications/editors/vscode/extensions/google.selinux-policy-languages/default.nix
new file mode 100644
index 000000000000..89e1370be033
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/google.selinux-policy-languages/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    publisher = "google";
+    name = "selinux-policy-languages";
+    version = "0.1.0";
+    hash = "sha256-keLfXZyyn6pTzYIE4ky8m1JQb0BtztIBRKGh1sEe9Y4=";
+  };
+
+  meta = {
+    changelog = "https://github.com/google/selinux-policy-languages/blob/HEAD/CHANGELOG.md";
+    description = "Visual Studio Code extension providing syntax highlighting for the SELinux kernel policy language and Common Intermediate Language (CIL)";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=google.selinux-policy-languages";
+    homepage = "https://github.com/google/selinux-policy-languages";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+}
