From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CI checkout action: parallel git worktree add races and fails with failed to read .git/worktrees/.../commondir
Date: Sun, 19 Apr 2026 01:44:55 +0000
Message-ID: <511286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511286
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The custom nixpkgs checkout action can fail while creating multiple worktrees in
parallel.

The failing step is `Checkout the merge commit`, before any Nix build starts.
The action currently does:

- one `git fetch` for all required SHAs
- `Promise.all(...)` over multiple `git worktree add ... --no-checkout` calls

This intermittently fails with errors like:
```console
fatal: failed to read .git/worktrees/untrusted-pinned/commondir: Undefined error: 0
```
I reproduced the same failure outside of CI with a minimal repository by
running multiple `git worktree add ... --no-checkout` commands concurrently
against the same `.git` directory.

This does not appear to be specific to duplicate SHAs, and it does not appear
to be macOS-specific. I reproduced it locally on both macOS and Linux with Git
2.53.0.

### Steps to reproduce

1. Look at a failing nixpkgs Actions job, for example:
   https://github.com/NixOS/nixpkgs/actions/runs/24617683558/job/71982665869?pr=511276
2. In the `Build / darwin: shell` job, inspect the `Checkout the merge commit`
   step.
3. Note that the checkout action creates multiple worktrees in parallel in
   `.github/actions/checkout/action.yml`.
4. Reproduce locally with a minimal repo by running several concurrent
   `git worktree add <path> <sha> --no-checkout` commands against the same
   repo.
5. After a few iterations, one of the parallel `git worktree add` calls fails
   while reading another worktree admin dir's `commondir` file.

### Expected behaviour

The checkout action should consistently create all requested worktrees without
failing before the build begins.

### Relevant log output

From the failing nixpkgs CI job:
```console
Checking out the following commits: [
  {
    sha: 'eda44fff9abc250e801cc9fe022d8cbd8daa15ef',
    path: 'untrusted'
  },
  {
    sha: '02f3fa0374fa13707d42d55d58ecc76b091f223c',
    path: 'untrusted-pinned'
  },
  { sha: '4f8b2af3b1708e669d3f5c8d984f857269983340', path: 'trusted' },
  {
    sha: '02f3fa0374fa13707d42d55d58ecc76b091f223c',
    path: 'trusted-pinned'
  }
]

Preparing worktree (detached HEAD eda44fff9)
Preparing worktree (detached HEAD 02f3fa037)
Preparing worktree (detached HEAD 4f8b2af3b)
fatal: failed to read .git/worktrees/untrusted-pinned/commondir: Undefined error: 0
```
Local reproduction on Linux with Git 2.53.0:
```console
FAILED iteration 6
fatal: failed to read .git/worktrees/c/commondir: Success
```
Local reproduction on macOS with Git 2.53.0:
```console
fatal: failed to read .git/worktrees/a/commondir: Undefined error: 0
```
### Additional context

The relevant nixpkgs code is here:

- `.github/workflows/build.yml`
- `.github/actions/checkout/action.yml`

In the checkout action, the race appears to come from:
```js
await Promise.all(
  commits.map(async ({ sha, path }) => {
    await run('git', 'worktree', 'add', join('nixpkgs', path), sha, '--no-checkout')
    await run('git', '-C', join('nixpkgs', path), 'sparse-checkout', 'disable')
    await run('git', '-C', join('nixpkgs', path), 'checkout', '--progress')
  })
)
```
I did not find an existing nixpkgs GitHub issue or open PR for this exact
failure. I did find a Discourse report with the same symptom:

- https://discourse.nixos.org/t/pr-darwin-build-check-failed-at-merge-commit-checkout/76996

I also found upstream Git mailing list discussion showing that concurrent
`git worktree add` is already known to be racy in other ways:

- https://www.spinics.net/lists/git/msg523080.html
- https://www.spinics.net/lists/git/msg523374.html

Those threads discuss intermittent failures from running `git worktree add` in
parallel against the same repository. My local reproducer suggests the nixpkgs
failure is another instance of that broader class of bug.

A likely fix in nixpkgs is to serialize `git worktree add` calls in the
checkout action instead of running them in parallel.

### System metadata

CI runner:
- GitHub Actions `macos-14`
- `git version 2.53.0`

Local reproductions:
- macOS, `git version 2.53.0`
- Linux, `git version 2.53.0`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511286
