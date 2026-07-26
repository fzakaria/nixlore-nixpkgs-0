From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwm: init at 1.3.0
Date: Sun, 26 Jul 2026 14:40:56 +0000
Message-ID: <545222.c5083958794@nixpkgs.nixlore.dev>
In-Reply-To: <545222@nixpkgs.nixlore.dev>
References: <545222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545222#issuecomment-5083958794
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick note, it looks like somehow [this bullet](https://github.com/NixOS/nixpkgs/blob/30464ed5a4b93919ad3a5a153c0d76fcbcf2bfea/.github/PULL_REQUEST_TEMPLATE.md#L29C1-L29C42) got removed from your PR description, so you should review that if you haven't already:

> - [ ] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/30464ed5a4b93919ad3a5a153c0d76fcbcf2bfea/CONTRIBUTING.md#automationai-policy).

I debugged the Linux build failures with Claude; looks like this is a pretty standard case of tests that aren't written in a way to be compatible with Nix's build sandboxing. They pass on macOS because Nix isn't able to do the same kind of sandboxing there. In short, a couple of the tests assume that a Git identity is available, and that Git/grep/etc can be reached with `PATH=/usr/bin:/bin`.

Expand this for an `npb` report with a concrete patch, but since you're the upstream author, there's probably a better fix you can do upstream instead.
## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · a32a4b2e99430a3eeee45008f6ed0e17dc9189c9 → be6918e50904d8bf646f0edd6cd59f5d6bb0fd34\*

Expand this for a reproducible command.
```sh
npb --base a32a4b2e99430a3eeee45008f6ed0e17dc9189c9 --head be6918e50904d8bf646f0edd6cd59f5d6bb0fd34 --patch /dev/stdin -s x86_64-linux -s aarch64-linux -s aarch64-darwin <<'PATCH'
diff --git a/pkgs/by-name/gw/gwm/package.nix b/pkgs/by-name/gw/gwm/package.nix
index 920df0e797ed..865172b9dd2b 100644
--- a/pkgs/by-name/gw/gwm/package.nix
+++ b/pkgs/by-name/gw/gwm/package.nix
@@ -8,6 +8,8 @@
   installShellFiles,
   makeWrapper,
   gitMinimal,
+  gnugrep,
+  coreutils,
   versionCheckHook,
   writableTmpDirAsHomeHook,
   nix-update-script,
@@ -28,6 +30,34 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
+  # The integration suite shells out to the `git` CLI for the setup commits it
+  # relies on (e.g. advancing a remote branch in worktree_integration.rs), but
+  # `init_repo` only configures an identity for the libgit2 init commit — not
+  # for the CLI. On a normal dev machine git auto-derives a committer identity
+  # from the system, so those CLI commits succeed; the Nix sandbox has no
+  # gitconfig and no auto-detectable identity, so they fail silently and the
+  # tests that depend on their effect break. Supply an identity for every git
+  # invocation in the suite.
+  env = {
+    GIT_AUTHOR_NAME = "gwm-test";
+    GIT_AUTHOR_EMAIL = "gwm@test";
+    GIT_COMMITTER_NAME = "gwm-test";
+    GIT_COMMITTER_EMAIL = "gwm@test";
+  };
+
+  # The pre-commit hook tests invoke `.githooks/pre-commit` under an
+  # `env_clear()`ed environment with a hardcoded `PATH=/usr/bin:/bin`, matching
+  # a normal machine where those dirs carry git/grep/coreutils. The Nix sandbox
+  # has neither directory populated, so the hook cannot find `git`, `grep` or
+  # `dirname` and the gate tests fail. Append the real tool paths so the hook
+  # resolves them; the stub dir stays first, preserving stub precedence.
+  postPatch = ''
+    substituteInPlace tests/precommit_hook_tests.rs \
+      --replace-fail '"{}:/usr/bin:/bin"' '"{}:/usr/bin:/bin:@gwmToolPath@"' \
+      --replace-fail '"/usr/bin:/bin".into()' '"/usr/bin:/bin:@gwmToolPath@".into()' \
+      --replace-fail '@gwmToolPath@' '${lib.makeBinPath [ gitMinimal gnugrep coreutils ]}'
+  '';
+
   # `git2` is built with the `vendored-libgit2` feature and `libz-sys` with
   # `static`, so libgit2 and zlib are compiled from source: cmake and perl are
   # all the C side needs, and there is no system libgit2/openssl to plumb.
PATCH
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 1 package
- `gwm`

### `aarch64-linux`

➖ → ✅ · 1 package
- `gwm`

### `aarch64-darwin`

➖ → ✅ · 1 package
- `gwm`
