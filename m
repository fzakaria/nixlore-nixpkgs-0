From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mole-cleaner: 1.46.0 -> 1.58.0
Date: Thu, 08 Oct 2026 06:30:35 +0000
Message-ID: <571553.r5452517953@nixpkgs.nixlore.dev>
In-Reply-To: <571553@nixpkgs.nixlore.dev>
References: <571553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571553#pullrequestreview-5452517953
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tested head `651fe71e7aeaeb6e0c9033bc37131ca5ded80b3f` on a native aarch64-darwin Mac with `sandbox = true` and `sandbox-fallback = false`. The unchanged package fails in checkPhase, matching the existing CI result.

The cancellation tests' stub executes `/usr/bin/tail`, which the sandbox cannot access, so it exits before cancellation. The `/Users/another-account` case also assumes that `/Users` is accessible for an existing-parent comparison. The proposed patch uses Nix-store tail and conditionally skips only that subtest, keeping the other critical-root and cancellation tests.

A diagnostic run with only `doCheck=false` also failed in installPhase with three cwd errors and an empty Bash completion. This confirms a later entrypoint problem: `mole` calls `/bin/pwd -P` before dispatch, including completion/version, but that executable is unavailable in the sandbox. The patch uses Bash's builtin, patches shebangs before executing completions, and writes completions to files with nonempty checks so generator errors cannot be hidden by process substitutions.

Please also retain the removed interactive-update suppression. A cached update message can enable U, which invokes `update_mole` directly and bypasses the wrapper's update guard.

With the proposed patch, the native strict-sandbox build succeeds through Go tests, completion installation, and versionCheckHook. Help, analysis JSON, completions, and update/remove guards also pass smoke checks. The existing two ps-dependent exclusions remain. No nixpkgs-review-gha change is needed; it already offers `aarch64-darwin=yes_sandbox_true`.

Suggested patch against the reviewed head:
```diff
diff --git a/pkgs/by-name/mo/mole-cleaner/package.nix b/pkgs/by-name/mo/mole-cleaner/package.nix
index 9608de7e06bd..3a52dc97f9b4 100644
--- a/pkgs/by-name/mo/mole-cleaner/package.nix
+++ b/pkgs/by-name/mo/mole-cleaner/package.nix
@@ -48,8 +48,23 @@ buildGoModule (finalAttrs: {
 
   __structuredAttrs = true;
 
+  # Match upstream's static Go binaries and stripped release builds.
   env.CGO_ENABLED = 0;
 
+  patches = [ ./sandbox-tests.patch ];
+
+  postPatch = ''
+    # The cancellation tests need a long-running process inside the sandbox.
+    substituteInPlace cmd/analyze/analyze_test.go \
+      --replace-fail /usr/bin/tail ${lib.getExe' coreutils "tail"}
+
+    # /bin/pwd is unavailable in the Darwin sandbox; Bash provides pwd -P.
+    # Suppress the interactive updater for a Nix-managed installation.
+    substituteInPlace mole \
+      --replace-fail '/bin/pwd -P' 'pwd -P' \
+      --replace-fail 'update_message="$(read_update_message_cache "$msg_cache")"' 'update_message=""'
+  '';
+
   buildInputs = [
     bash
   ];
@@ -103,10 +118,16 @@ buildGoModule (finalAttrs: {
   '';
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # Completions run before fixupPhase's automatic shebang patching.
+    patchShebangs $out/libexec/mole
+    for shell in bash fish zsh; do
+      $out/bin/mo completion "$shell" > "mo.$shell"
+      test -s "mo.$shell"
+    done
     installShellCompletion --cmd mo \
-      --bash <($out/bin/mo completion bash) \
-      --fish <($out/bin/mo completion fish) \
-      --zsh <($out/bin/mo completion zsh)
+      --bash mo.bash \
+      --fish mo.fish \
+      --zsh mo.zsh
   '';
 
   nativeInstallCheckInputs = [
diff --git a/pkgs/by-name/mo/mole-cleaner/sandbox-tests.patch b/pkgs/by-name/mo/mole-cleaner/sandbox-tests.patch
new file mode 100644
index 000000000000..6a49b3a63a24
--- /dev/null
+++ b/pkgs/by-name/mo/mole-cleaner/sandbox-tests.patch
@@ -0,0 +1,17 @@
+diff --git a/cmd/analyze/delete_test.go b/cmd/analyze/delete_test.go
+--- a/cmd/analyze/delete_test.go
++++ b/cmd/analyze/delete_test.go
+@@ -268,6 +268,13 @@ func TestValidateTrashTargetRejectsCriticalRoots(t *testing.T) {
+ 
+ 	for _, path := range tests {
+ 		t.Run(path, func(t *testing.T) {
++			// Account-root protection compares the parent with an existing
++			// /Users directory, which is unavailable in the Nix build sandbox.
++			if path == "/Users/another-account" {
++				if _, err := os.Stat("/Users"); err != nil {
++					t.Skipf("/Users is unavailable: %v", err)
++				}
++			}
+ 			if err := validateTrashTarget(path); err == nil || !strings.Contains(err.Error(), "protected path") {
+ 				t.Fatalf("validateTrashTarget(%q) error = %v, want protected path error", path, err)
+ 			}
```
Review and patch prepared with Codex using GPT-6, with separate review agents and native Nix build/runtime verification. Reviewed by the submitting maintainer before posting.
