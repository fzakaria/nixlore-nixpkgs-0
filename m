From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shellCompletionHook: init
Date: Wed, 18 Mar 2026 04:45:44 +0000
Message-ID: <500925.patch.29a4f752ff31@nixpkgs.nixlore.dev>
In-Reply-To: <500925@nixpkgs.nixlore.dev>
References: <500925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500925/commits/29a4f752ff3170a94369a2bdf3571a28bbc9e4f8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sh/shellCompletionHook/hook.sh   | 49 +++++++++++++++++++
 .../sh/shellCompletionHook/package.nix        | 16 ++++++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/sh/shellCompletionHook/hook.sh
 create mode 100644 pkgs/by-name/sh/shellCompletionHook/package.nix

diff --git a/pkgs/by-name/sh/shellCompletionHook/hook.sh b/pkgs/by-name/sh/shellCompletionHook/hook.sh
new file mode 100644
index 000000000000..0faf7829e716
--- /dev/null
+++ b/pkgs/by-name/sh/shellCompletionHook/hook.sh
@@ -0,0 +1,49 @@
+# shellcheck shell=bash
+
+shellCompletionHook() {
+  echo "Executing shellCompletionHook"
+
+  # large parts of this is taken from versionCheckHook
+  local cmdProgram cmdArg
+
+  if [[ ! -z "${NIX_MAIN_PROGRAM-}" ]]; then
+    cmdProgram="${!outputBin}/bin/${NIX_MAIN_PROGRAM}"
+  elif [[ ! -z "${pname-}" ]]; then
+    echo "shellCompletionHook: Package \`${pname}\` does not have the \`meta.mainProgram\` attribute." \
+      "We'll assume that the main program has the same name for now, but this behavior is deprecated," \
+      "because it leads to surprising errors when the assumption does not hold." \
+      "If the package has a main program, please set \`meta.mainProgram\` in its definition to make this warning go away." \
+    cmdProgram="${!outputBin}/bin/${pname}"
+  else
+    echo "shellCompletionHook: \$NIX_MAIN_PROGRAM and \$pname are empty, so" \
+        "we don't know how to run the shellCompletionHook." \
+        "To fix this, set one of \`meta.mainProgram\` or \`pname\`." >&2
+    exit 2
+  fi
+
+
+  if [[ ! -x "$cmdProgram" ]]; then
+    echo "shellCompletionHook: $cmdProgram was not found, or is not an executable" >&2
+    exit 2
+  fi
+
+  if [[ -z "${shellCompletionProgramArg}" ]]; then
+    for cmdArg in "completion"; do
+      ( installShellCompletion --cmd "${cmdProgram##*/}" \
+        --bash <("$cmdProgram" $cmdArg bash) \
+        --fish <("$cmdProgram" $cmdArg fish) \
+        --zsh <("$cmdProgram" $cmdArg zsh) ) && break
+    done
+  else
+    cmdArg="shellCompletionProgramArg"
+    installShellCompletion --cmd "$cmdProgram" \
+      --bash <("$cmdProgram" $cmdArg --bash) \
+      --fish <("$cmdProgram" $cmdArg --fish) \
+      --zsh <("$cmdProgram" $cmdArg --zsh) && break
+    exit 2
+  fi
+
+  echo "Finished shellCompletionHook"
+}
+
+postInstallHooks+=(shellCompletionHook)
diff --git a/pkgs/by-name/sh/shellCompletionHook/package.nix b/pkgs/by-name/sh/shellCompletionHook/package.nix
new file mode 100644
index 000000000000..521bb852b3dc
--- /dev/null
+++ b/pkgs/by-name/sh/shellCompletionHook/package.nix
@@ -0,0 +1,16 @@
+{
+  lib,
+  makeSetupHook,
+  installShellFiles,
+}:
+
+makeSetupHook {
+  name = "shellCompletionHook";
+  propagatedNativeBuildInputs = [
+    installShellFiles
+  ];
+  meta = {
+    description = "Install shell completions";
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+} ./hook.sh
