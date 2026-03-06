From: "champignoom" <champignoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: distrobox: fails to inherit or select timezone
Date: Fri, 06 Mar 2026 06:53:32 +0000
Message-ID: <497118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497118
X-GitHub-Login: champignoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Inside distrobox/archlinux, `date` shows UTC+0 time, regardless of host timezone.

### Steps to reproduce

- Ensure nonzero timezone on nixos host, e.g. `time.timeZone = "Australia/Darwin"`;
- `distrobox enter archlinux`
- inside the container, run `date`

### Expected behaviour

Some non UTC+0 date is shown.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

NixOS sets `TZDIR` to `/etc/zoneinfo`, which is not mounted inside distrobox, hence the bug.

A temporary suboptimal fix would be e.g. to manually `export TZDIR=/usr/share/zoneinfo; export TZ=Australia/Darwin`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 25.11 (Xantusia), 25.11.20260122.078d69f`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/ws6jqxhhvy2nzjqmp7h8a1546ygrsfk6-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/497118
