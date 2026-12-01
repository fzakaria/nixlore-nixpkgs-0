From: "Benjamin Levy" <7348004+io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/87] sbstck-dl: init at 0.10.1
Date: Tue, 01 Dec 2026 15:28:12 +0000
Message-ID: <596149.patch.1813443cd0c4@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/1813443cd0c47950e88207c34a892b7dbf830b1b
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/sb/sbstck-dl/package.nix | 37 +++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/sb/sbstck-dl/package.nix

diff --git a/pkgs/by-name/sb/sbstck-dl/package.nix b/pkgs/by-name/sb/sbstck-dl/package.nix
new file mode 100644
index 000000000000..6d0e0e580360
--- /dev/null
+++ b/pkgs/by-name/sb/sbstck-dl/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoLatestModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoLatestModule (finalAttrs: {
+  pname = "sbstck-dl";
+  version = "0.10.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "alexferrari88";
+    repo = "sbstck-dl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lIC7AGfHe/49fuls4aNXYQ/tYtdeG9jv7+kqsdHsWz4=";
+  };
+
+  vendorHash = "sha256-cc92Q6HxZkjqwK/iYdrvfM+AKM4gLVQ197wlaR2H6rc=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool for downloading Substack newsletters for archival purposes, offline reading, or data analysis";
+    homepage = "https://github.com/alexferrari88/sbstck-dl";
+    changelog = "https://github.com/alexferrari88/sbstck-dl/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ io12 ];
+    mainProgram = "sbstck-dl";
+  };
+})
