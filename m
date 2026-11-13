From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revdiff: init at 1.15.0
Date: Fri, 13 Nov 2026 13:35:03 +0000
Message-ID: <587682.patch.b7c5c889a392@nixpkgs.nixlore.dev>
In-Reply-To: <587682@nixpkgs.nixlore.dev>
References: <587682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587682/commits/b7c5c889a3921eba03867bde9918f3758abf5580
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/re/revdiff/package.nix | 81 +++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/re/revdiff/package.nix

diff --git a/pkgs/by-name/re/revdiff/package.nix b/pkgs/by-name/re/revdiff/package.nix
new file mode 100644
index 000000000000..9a0ff06e241b
--- /dev/null
+++ b/pkgs/by-name/re/revdiff/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  bash,
+  buildGoModule,
+  coreutils,
+  fetchFromGitHub,
+  gitMinimal,
+  installShellFiles,
+  python3,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "revdiff";
+  version = "1.15.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "umputun";
+    repo = "revdiff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5KJ8q4cDLiFP64iCAt5NvJ9lm4zF9R9snGRiOtxEGis=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "app/revdiff" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  nativeCheckInputs = [
+    gitMinimal
+    python3
+  ];
+
+  postPatch = ''
+    # Test fixtures run in a sandbox without system interpreter or utility paths.
+    substituteInPlace app/revdiff/testdata/plugin-exit-code/*.sh \
+      --replace-fail '/usr/bin/env bash' '${lib.getExe bash}'
+    substituteInPlace app/revdiff/plugin_exit_code_test.go \
+      --replace-fail '/usr/bin/env bash' '${lib.getExe bash}' \
+      --replace-fail '/bin/sleep' '${lib.getExe' coreutils "sleep"}' \
+      --replace-fail '/usr/bin/touch' '${lib.getExe' coreutils "touch"}'
+    patchShebangs --build \
+      .claude-plugin/skills/revdiff/scripts \
+      plugins/codex/skills/revdiff/scripts \
+      plugins/revdiff-planning/scripts
+    substituteInPlace \
+      .claude-plugin/skills/revdiff/scripts/launch-revdiff.sh \
+      plugins/codex/skills/revdiff/scripts/launch-revdiff.sh \
+      --replace-fail '/usr/bin/env' '${lib.getExe' coreutils "env"}'
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.revision=${finalAttrs.version}"
+  ];
+
+  preCheck = ''
+    # TestGitTopLevel expects the source directory to be a Git repository.
+    git init --initial-branch=main
+  '';
+
+  postInstall = ''
+    installShellCompletion completions/*
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Terminal interface for reviewing diffs, files, and documents with inline annotations";
+    homepage = "https://github.com/umputun/revdiff";
+    changelog = "https://github.com/umputun/revdiff/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sheeeng ];
+    mainProgram = "revdiff";
+  };
+})
