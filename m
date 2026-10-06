From: =?utf-8?q?No=C3=AF_van_Mondfrans?= <97160381+Annoiiyed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openspec-reviewer: init at 1.0.1
Date: Tue, 06 Oct 2026 18:49:28 +0000
Message-ID: <570972.patch.360c00f14537@nixpkgs.nixlore.dev>
In-Reply-To: <570972@nixpkgs.nixlore.dev>
References: <570972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570972/commits/360c00f145378dc92ff4f090fbb576f5228982d1
X-GitHub-Login: Annoiiyed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/op/openspec-reviewer/package.nix | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/op/openspec-reviewer/package.nix

diff --git a/pkgs/by-name/op/openspec-reviewer/package.nix b/pkgs/by-name/op/openspec-reviewer/package.nix
new file mode 100644
index 000000000000..a5ebb54f920c
--- /dev/null
+++ b/pkgs/by-name/op/openspec-reviewer/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  gitMinimal,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "openspec-reviewer";
+  version = "1.0.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Sans-Self";
+    repo = "OpenSpec-Reviewer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-z0Pd0v5sDrjt5TylODAc4xIEMq41mYGX6u8QIWU9RWA=";
+  };
+
+  cargoHash = "sha256-kKQ+COtzHPqmH4v9dAnusjQ6FKecLTSjQTfvRcJVBCA=";
+
+  nativeCheckInputs = [
+    gitMinimal
+    writableTmpDirAsHomeHook
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Review OpenSpec changes as semantic diffs";
+    homepage = "https://github.com/Sans-Self/OpenSpec-Reviewer";
+    changelog = "https://github.com/Sans-Self/OpenSpec-Reviewer/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Annoiiyed ];
+    mainProgram = "openspec-reviewer";
+    platforms = lib.platforms.unix;
+  };
+})
