From: =?utf-8?q?Luka_Bla=C5=A1kovi=C4=87?= <lblasc@tvbeat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zerofs: init at 0.18.0
Date: Wed, 26 Nov 2025 07:02:08 +0000
Message-ID: <465169.patch.c1a4ccb383c0@nixpkgs.nixlore.dev>
In-Reply-To: <465169@nixpkgs.nixlore.dev>
References: <465169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465169/commits/c1a4ccb383c095673bef4bf22530279d64c7ce01
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zerofs/package.nix | 48 ++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ze/zerofs/package.nix

diff --git a/pkgs/by-name/ze/zerofs/package.nix b/pkgs/by-name/ze/zerofs/package.nix
new file mode 100644
index 000000000000..4911a894be52
--- /dev/null
+++ b/pkgs/by-name/ze/zerofs/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  rust-jemalloc-sys,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zerofs";
+  version = "0.18.0";
+
+  src = fetchFromGitHub {
+    owner = "Barre";
+    repo = "ZeroFS";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-G+kXAlPfo3YhAGy9nkKCL7384dWUvPr4cZ+WIX99OSc=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/zerofs";
+
+  cargoHash = "sha256-XbjtlWQkXanOo7SbbgsZNXj5SKy0PQAd2eRM/9f9gLs=";
+
+  buildInputs = [ rust-jemalloc-sys ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Filesystem That Makes S3 your Primary Storage.";
+    longDescription = ''
+      ZeroFS makes S3 storage feel like a real filesystem. It provides file-level access
+      via NFS and 9P and block-level access via NBD.
+    '';
+    homepage = "https://www.zerofs.net";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      lblasc
+    ];
+    changelog = "https://github.com/Barre/ZeroFS/releases/tag/v${finalAttrs.version}";
+    mainProgram = "zerofs";
+  };
+})
