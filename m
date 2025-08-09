From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nsncd: /var/run/nscd/socket cannot be created
Date: Sat, 09 Aug 2025 12:51:07 +0000
Message-ID: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)
- Stable (25.05)

### Describe the bug

After fresh install of NixOS on my PC, I get this error:
```
Aug 09 12:18:55 gaming nsncd[1812]: Aug 09 10:18:55.558 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
Aug 09 12:18:55 gaming nsncd[1812]: Error: Read-only file system (os error 30)
Aug 09 12:18:55 gaming systemd[1]: nscd.service: Main process exited, code=exited, status=1/FAILURE
Aug 09 12:18:55 gaming systemd[1]: nscd.service: Failed with result 'exit-code'.
Aug 09 12:18:55 gaming systemd[1]: Failed to start Name Service Cache Daemon (nsncd).
```

System seems to boot, but `nixos-rebuild switch` obviously fails with this service failing.

### Steps to reproduce

What I have done is:
1. On another computer with nixos-unstable, created a custom ISO (needed it because of my weird LVM raid0 setup)
2. Installed the system manually via `nixos-install`
3. Tried rebuilding with `upgrade-all`

### Expected behaviour

nsncd should not fail starting, /var/run/nscd should be present

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11pre840654.c2ae88e026f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/adimvwhbppan4sq5kyrk14ysrbskb8b9-nixos/nixos`
```

### Notify maintainers

@flokli @picnoir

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
GitHub: https://github.com/NixOS/nixpkgs/issues/432251
