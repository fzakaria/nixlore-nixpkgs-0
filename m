From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.uv-dynamic-versioning if Git has `withBreakingChanges = true`
Date: Thu, 12 Nov 2026 09:56:30 +0000
Message-ID: <587100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587100
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```console
$ git switch --detach f4a03c008967841f2a0b3cb7c436fc6fc31671f6  # nixos-unstable

$ nix-build -A python3Packages.uv-dynamic-versioning --arg overlays '[ (final: prev: { git = prev.git.override { withBreakingChanges = true; }; }) ]'
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
if with_exceptions and status != 0:
>           raise GitCommandError(redacted_command, status, stderr_value, stdout_value)
E           git.exc.GitCommandError: Cmd('/nix/store/nvr28sbd741dhlwfx1p8pmi1crk3zk73-git-minimal-2.56.0/bin/git') failed due to: exit code(128)
E             cmdline: /nix/store/nvr28sbd741dhlwfx1p8pmi1crk3zk73-git-minimal-2.56.0/bin/git init
E             stderr: 'fatal: could not open '/build/source/.git/refs/heads' for writing: Is a directory'

/nix/store/m7b863dd7jxysq22kqhv4sprph4jpd5d-python3.14-gitpython-3.1.62/lib/python3.14/site-packages/git/cmd.py:1579: GitCommandError
```

### Additional context

Parent issue for tracking Git v3 breaking changes: #567918

This isn't an immediate problem, but it will need resolving before Nixpkgs can adopt Git v3 with its breaking changes.

I think at least part of the problem is highlighted here:

https://github.com/NixOS/nixpkgs/blob/f4a03c008967841f2a0b3cb7c436fc6fc31671f6/pkgs/development/python-modules/uv-dynamic-versioning/default.nix#L30-L31

`leaveDotGit` documentation instructs to "only use this for testing purposes or in conjuction with removing the `.git` directory in `postFetch`."  I'm not 100% certain we'll be able to continue supporting use of `leaveDotGit` in FODs.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.11 (Zokor), 26.11.20261105.f9a75f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/69cv4qac0rr54nkyq5wmz1yramz7xz1z-source`

### Notify maintainers

@GaetanLepage

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/587100
