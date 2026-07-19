From: "k" <kashinathks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tokentopper: init at 0.5.1
Date: Sun, 19 Jul 2026 06:41:03 +0000
Message-ID: <543426.patch.59cd1ebe6fad@nixpkgs.nixlore.dev>
In-Reply-To: <543426@nixpkgs.nixlore.dev>
References: <543426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543426/commits/59cd1ebe6fad05131a1ed46612c4369a7d225384
X-GitHub-Login: Juskashi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 maintainers/maintainer-list.nix         |  5 ++
 pkgs/by-name/to/tokentopper/package.nix | 66 +++++++++++++++++++++++++
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/to/tokentopper/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 63ef1e025c0d..18f9eb339c83 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14049,6 +14049,11 @@
     githubId = 5124422;
     name = "Julien Urraca";
   };
+  juskashi = {
+    github = "Juskashi";
+    githubId = 305914940;
+    name = "Juskashi";
+  };
   justanotherariel = {
     email = "ariel@ebersberger.io";
     github = "justanotherariel";
diff --git a/pkgs/by-name/to/tokentopper/package.nix b/pkgs/by-name/to/tokentopper/package.nix
new file mode 100644
index 000000000000..9b6ed81bb830
--- /dev/null
+++ b/pkgs/by-name/to/tokentopper/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  jq,
+  nix-update-script,
+  runCommand,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "tokentopper";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "Kalmantic";
+    repo = "tokentopper";
+    tag = "tokentopper-v${finalAttrs.version}";
+    hash = "sha256-e6qlGlQ6Nmlxp7ZZFsz2VoVmPOfsKuuFnX8eBS9RpQ8=";
+  };
+
+  npmDepsHash = "sha256-iv3S/g0Fwwl2d9tlYAcmqI7SUVIBIrJtUaecb+uEdeI=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests.smoke = runCommand "tokentopper-smoke-test" {
+      nativeBuildInputs = [
+        finalAttrs.finalPackage
+        jq
+      ];
+    } ''
+      export HOME="$(mktemp -d)"
+      mkdir -p "$HOME/.claude/projects/nix-smoke"
+      printf '%s\n' '{"type":"assistant","timestamp":"2026-07-01T10:00:00.000Z","sessionId":"nix-smoke","message":{"id":"nix-smoke-message","model":"claude-sonnet-4","usage":{"input_tokens":100,"output_tokens":25}}}' \
+        > "$HOME/.claude/projects/nix-smoke/session.jsonl"
+      tokentopper json > report.json
+      jq -e '
+        .schema == "tokentopper-summary/1" and
+        .tool.name == "tokentopper" and
+        .tool.version == "${finalAttrs.version}" and
+        (has("machine") | not)
+      ' report.json
+      touch "$out"
+    '';
+  };
+
+  meta = {
+    description = "Professional AI Usage Index for Claude Code, Codex, and OpenCode";
+    homepage = "https://openfactoryai.com/tools/tokentopper/";
+    changelog = "https://github.com/Kalmantic/tokentopper/releases/tag/tokentopper-v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ juskashi ];
+    mainProgram = "tokentopper";
+    platforms = lib.platforms.unix;
+  };
+})
