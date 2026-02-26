From: "wolcen" <wolcen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ddev: docker patch for default plugin locations must be included for proper plugin detection
Date: Thu, 26 Feb 2026 21:53:09 +0000
Message-ID: <494494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494494
X-GitHub-Login: wolcen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The docker package currently [patches](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/docker/cli-system-plugin-dir-from-env.patch#L29) the docker manager in order to locate cli-plugins (such as buildx/compose). This creates a situation where systems themselves attempting to use docker's API to detect plugins unable to locate them effectively.

Ref: [DDEV no longer can detect plugins on NixOS #8183](https://github.com/ddev/ddev/issues/8183)


### Steps to reproduce

1. `nix-shell -p docker ddev`
2. `ddev utility dockercheck`

Results in output including:
```
Docker buildx version check: compose build requires buildx 0.17.0 or later: docker CLI plugin "buildx" not found.
```

### Expected behaviour

DDEV should be able to find the installed plugins in their expected default locations per docker API

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Still relatively new to understanding Nix - apologies if this is landing in the incorrect place; I'll certainly move this to wherever it fits best with your guidance!

Is there a way we could e.g. set up one of the default locations and link the plugins there?

Or, should other packages (such as DDEV) also patch their codebase to match this change on NixOS?

Note that I did determine a per-user fix (in the referenced ticket) for home-manager users. Perhaps the "fix" is to update the documentation including recommendations such as that (or perhaps a more correct solution that iterates over the enabled plugins)? 🤷 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9-zen1, NixOS, 26.05 (Yarara), 26.05.20260226.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/94iw19npl8lfxlf63q0nypg9mg93nihq-source`

### Notify maintainers

@remyvv 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494494
