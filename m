From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teleport: tsh hardcodes nix store path in kube config
Date: Thu, 27 Nov 2025 11:40:04 +0000
Message-ID: <465569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465569
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Running `tsh kube login` on darwin generates `~/.kube/config` with the exec `command` pointing to the absolute `/nix/store/*-teleport-17.7.3-client/bin/tsh` path. This path can get garbage collected, causing subsequent `kubectl` commands to fail.

### Steps to reproduce

1. Run `tsh kube login <foo>`
2. Logout
3. Upgrade teleport and garbage collect the old teleport path
4. Run some `kubectl` command against the <foo> context

### Expected behaviour

Kubectl should still be able to login using `tsh`, but it fails to find the command.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Teleport gets the absolute tsh path from `os.Executable()`, at which point the tsh symlink is already resolved to the `/nix/store` (at least on darwin). So I'm not sure if there's a way to make it detect the stable profile path (e.g. `~/.nix-profile/bin/tsh`.

I wonder if we should just rewrite this to `tsh` and let kubectl use `PATH` to find it. I'm not sure why the absolute paths are actually needed here.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.13.2) 2.32.4`
 - nixpkgs: `/nix/store/26wc3g7n8x5pnhlpsmkbxqf732kp4d9n-source`

### Notify maintainers

@JuliusFreudenberger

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465569
