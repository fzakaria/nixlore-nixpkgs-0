From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-git: cannot fetch branch when using `--deepClone`
Date: Mon, 22 Dec 2025 15:34:56 +0000
Message-ID: <473332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473332
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

As of cca4ec8008dbbb571575a0aa7f044ceeb0288fb6 / #465497, some fetches specifying the target as, e.g., `refs/heads/main` have started failing with errors such as the below:
```
refer to FETCH_HEAD as its original name refs/heads/main
fatal: FETCH_HEAD: not a valid SHA1
```
```
refer to FETCH_HEAD as its original name refs/heads/main
fatal: update_ref failed for ref 'refs/heads/main': cannot update ref 'refs/heads/main': trying to write non-commit object d5aef6e4d58cfe1549adef5b436f3ace984e8c86 to branch 'refs/heads/main'
```
### Steps to reproduce

1.  In Bash, set up a test function:

    ```bash
    test_fetch_git () {
        nixpkgs_revision="$1"
        target_repo="$2"
        target_ref="$3"
        nix --experimental-features 'nix-command flakes' \
            shell --ignore-env \
            github:NixOS/nixpkgs?ref=nixpkgs-unstable#nix \
            github:NixOS/nixpkgs?ref="$nixpkgs_revision"#nix-prefetch-git \
            --command nix-prefetch-git \
                --url "$target_repo" \
                --rev "$target_ref" \
                --deepClone
    }
    ```
2.  Verify things work as expected at commit cdf2d5b10d798626c1ada151de14be402b70d697:

    ```bash
    for repo in gitster/git me-and/nixcfg me-and/toil; do
        logfile="$(mktemp nix-prefetch-git-output.XXXX)"
        if test_fetch_git cdf2d5b10d798626c1ada151de14be402b70d697 https://github.com/"$repo" refs/heads/main >&"$logfile"; then
            echo Successfully fetched "$repo"
            rm "$logfile"
        else
            echo Error fetching "$repo"
            echo See "$logfile" for logs
        fi
    done
    ```
    Note everything succeeds.

3.  Try again, but at cca4ec8008dbbb571575a0aa7f044ceeb0288fb6, with this change:

    ```bash
    for repo in gitster/git me-and/nixcfg me-and/toil; do
        logfile="$(mktemp nix-prefetch-git-output.XXXX)"
        if test_fetch_git cca4ec8008dbbb571575a0aa7f044ceeb0288fb6 https://github.com/"$repo" refs/heads/main >&"$logfile"; then
            echo Successfully fetched "$repo"
            rm "$logfile"
        else
            echo Error fetching "$repo"
            echo See "$logfile" for logs
        fi
    done
    ```
    This time, both the gitster/git and me-and/nixcfg clones fail. The me-and/toil one still works; I haven't worked out why there's this difference in behaviour.

### Expected behaviour

In all cases, the nix-prefetch-git commands continue to work

### Screenshots

_No response_

### Relevant log output
```console
Initialized empty Git repository in /tmp/git-checkout-tmp-qj5V6X9W/clone/.git/
From https://github.com/me-and/nixcfg
 * [new branch]      auth-tokens -> origin/auth-tokens
 * [new branch]      checks      -> origin/checks
 * [new branch]      libtests    -> origin/libtests
 * [new branch]      main        -> origin/main
 * [new branch]      pdemail     -> origin/pdemail
 * [new branch]      updates     -> origin/updates
Switched to a new branch 'fetchgit'
fetching all tags...
refer to FETCH_HEAD as its original name refs/heads/main
fatal: FETCH_HEAD: not a valid SHA1
```
```console
Initialized empty Git repository in /tmp/git-checkout-tmp-Gjm7UfqB/clone/.git/
From https://github.com/gitster/git
 * [new branch]            ac/deglobal-fmt-merge-log-config -> origin/ac/deglobal-fmt-merge-log-config
<cut>
 * [new branch]            yc/xdiff-patience-optim -> origin/yc/xdiff-patience-optim
Switched to a new branch 'fetchgit'
fetching all tags...
From https://github.com/gitster/git
 * [new tag]               gitgui-0.10.0    -> gitgui-0.10.0
<cut>
 * [new tag]               spearce-gpg-pub  -> spearce-gpg-pub
refer to FETCH_HEAD as its original name refs/heads/main
fatal: update_ref failed for ref 'refs/heads/main': cannot update ref 'refs/heads/main': trying to write non-commit object d5aef6e4d58cfe1549adef5b436f3ace984e8c86 to branch 'refs/heads/main'
```
### Additional context

The issue is clearly being triggered by these lines that were added as part of this PR: https://github.com/NixOS/nixpkgs/blob/89746696de5f92182423797216e1be5fc84aae5b/pkgs/build-support/fetchgit/nix-prefetch-git#L290-L295

I'm not quite clear on what problem these lines fix. @ShamrockLee do you have a scenario where things fail without this code?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251102.b3d51a0`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/1wnxdqr2n1pj80lirh9pzsymslx8zd9l-source`

### Notify maintainers

nix-prefetch-git maintainer: @bennofs

Folk involved in #465497 (other than myself...): @ShamrockLee @philiptaron

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473332
