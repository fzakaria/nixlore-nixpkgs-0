From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todo-tree: init at 0.6.1
Date: Wed, 22 Jul 2026 11:21:26 +0000
Message-ID: <544510.patch.9ddcf98bf55a@nixpkgs.nixlore.dev>
In-Reply-To: <544510@nixpkgs.nixlore.dev>
References: <544510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544510/commits/9ddcf98bf55aa6348bcac28904ee177b7532892f
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/atrtde/todo-tree

Assisted-by: nix-init
---
 pkgs/by-name/to/todo-tree/package.nix | 36 +++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/to/todo-tree/package.nix

diff --git a/pkgs/by-name/to/todo-tree/package.nix b/pkgs/by-name/to/todo-tree/package.nix
new file mode 100644
index 000000000000..efc522638c89
--- /dev/null
+++ b/pkgs/by-name/to/todo-tree/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "todo-tree";
+  version = "0.6.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "atrtde";
+    repo = "todo-tree";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vGC7uvsWkPCwX7Z4wn21hRRbymEAbrnI5CB+crk/iNg=";
+  };
+
+  cargoHash = "sha256-869LvnJDDK0WnGa0N9OhU/bW7DINkm/VFmKe3IbCp/o=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line tool to find and display TODO-style comments in your codebase";
+    homepage = "https://github.com/atrtde/todo-tree";
+    changelog = "https://github.com/atrtde/todo-tree/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "todo-tree";
+  };
+})
