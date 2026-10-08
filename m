From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `git-lfs` fails to build if Git has `withBreakingChanges = true`
Date: Thu, 08 Oct 2026 14:21:25 +0000
Message-ID: <571745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571745
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git v3 breaking changes tracking issue: #567918

Git v3 (and Git v2 when compiled with breaking changes enabled) includes – as the name implies – several breaking changes. Building `git-lfs` in this mode currently fails.

Building on commit 847c87de24b9 on x86_64-linux, with the following command:

    nix-build --arg overlays '[ (final: prev: { git = prev.git.override { withBreakingChanges = true; }; }) ]' -A git-lfs

the build fails during the `checkPhase`:

Nix build logs from the failing build stage
```
Running phase: checkPhase
go: downloading github.com/stretchr/testify v1.6.1
go: downloading gopkg.in/yaml.v3 v3.0.1
go: downloading github.com/pmezard/go-difflib v1.0.0
go: downloading github.com/davecgh/go-spew v1.1.1
ok      github.com/git-lfs/git-lfs/v3/commands  0.016s
ok      github.com/git-lfs/git-lfs/v3/config    0.028s
ok      github.com/git-lfs/git-lfs/v3/creds     0.005s
ok      github.com/git-lfs/git-lfs/v3/errors    0.005s
ok      github.com/git-lfs/git-lfs/v3/filepathfilter    0.004s
ok      github.com/git-lfs/git-lfs/v3/fs        0.005s
--- FAIL: TestCurrentRefAndCurrentRemoteRef (0.04s)
    testutils.go:264: Error running git command 'git checkout master': exit status 1 error: pathspec 'master' did not match any file(s) known to git
--- FAIL: TestRecentBranches (0.05s)
    testutils.go:264: Error running git command 'git checkout master': exit status 1 error: pathspec 'master' did not match any file(s) known to git
--- FAIL: TestWorktrees (0.06s)
    testutils.go:264: Error running git command 'git checkout master': exit status 1 error: pathspec 'master' did not match any file(s) known to git
--- FAIL: TestWorktreesBareRepo (0.01s)
    testutils.go:264: Error running git command 'git config user.name Git LFS Tests': exit status 128 fatal: not in a git directory
--- FAIL: TestLocalRefs (0.03s)
    testutils.go:264: Error running git command 'git checkout master': exit status 1 error: pathspec 'master' did not match any file(s) known to git
--- FAIL: TestGetFilesChanges (0.05s)
    testutils.go:264: Error running git command 'git checkout master': exit status 1 error: pathspec 'master' did not match any file(s) known to git
FAIL
FAIL    github.com/git-lfs/git-lfs/v3/git       0.407s
FAIL
```
Reproducible result using npb
## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 847c87de24b991b6dacf9eb8fe8c2cd0b89d4c96 → 847c87de24b991b6dacf9eb8fe8c2cd0b89d4c96\*

Expand this for a reproducible command.
```sh
npb --base 847c87de24b991b6dacf9eb8fe8c2cd0b89d4c96 --head 847c87de24b991b6dacf9eb8fe8c2cd0b89d4c96 --patch /dev/stdin --no-tests -p git-lfs -s x86_64-linux <<'PATCH'
diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 9c656cbfa85a..ff171f19aecc 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -56,7 +56,7 @@
   cargo,
   rustc,
   nix-update-script,
-  withBreakingChanges ? false,
+  withBreakingChanges ? true,
 }:

 assert osxkeychainSupport -> stdenv.hostPlatform.isDarwin;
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

✅ → ❌ · 1 package
- `git-lfs`

This build failure will need to be resolved one way or another before we can make Git v3 the default in Nixpkgs. First step is probably working out whether this failure is specific to Nixpkgs or something that also affects upstream when using a version of Git compiled with breaking changes.

Tagging git-lfs maintainers: @Twey @savtrip

---
GitHub: https://github.com/NixOS/nixpkgs/issues/571745
