From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyjira: init at 2.19.2
Date: Sun, 29 Mar 2026 02:36:16 +0000
Message-ID: <504570.patch.22a9ff976c18@nixpkgs.nixlore.dev>
In-Reply-To: <504570@nixpkgs.nixlore.dev>
References: <504570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504570/commits/22a9ff976c185f7e838eb6542be2c45f3f188282
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Kristoffer Plagborg Bak Sørensen <57013304+kpbaks@users.noreply.github.com>
---
 pkgs/by-name/la/lazyjira/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/la/lazyjira/package.nix

diff --git a/pkgs/by-name/la/lazyjira/package.nix b/pkgs/by-name/la/lazyjira/package.nix
new file mode 100644
index 000000000000..0a60eea6be7e
--- /dev/null
+++ b/pkgs/by-name/la/lazyjira/package.nix
@@ -0,0 +1,54 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  gitMinimal,
+  lib,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "lazyjira";
+  version = "2.19.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "textfuel";
+    repo = "lazyjira";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ejisbVjzTFD6MStJ5uZfEdLwoHKS2912vKdEyl1VoAM=";
+  };
+
+  vendorHash = "sha256-ZRN4dETJhTgBn2S3w0dMJ9itoCWt/afe8FtCABp0l7Q=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  # Tests start local HTTP servers
+  __darwinAllowLocalNetworking = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lazygit but for Jira";
+    longDescription = ''
+      lazyjira is a keyboard-driven terminal UI for Jira Cloud and Jira
+      Server or Data Center, inspired by lazygit.  It lets you browse
+      issues, update statuses, read descriptions and more from the
+      terminal.
+    '';
+    homepage = "https://github.com/textfuel/lazyjira";
+    changelog = "https://github.com/textfuel/lazyjira/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "lazyjira";
+  };
+})
