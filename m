From: "ivany4" <ivany4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dnsmasq: prestart does not pass shellcheck
Date: Mon, 02 Feb 2026 14:04:02 +0000
Message-ID: <486291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486291
X-GitHub-Login: ivany4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When shellcheck is enabled for systemd scripts, enabling `services.dnsmasq` fails the check with warning:

```text
mkdir -m 755 -p /var/lib/dnsmasq
      ^-- SC2174 (warning): When used with -p, -m only applies to the deepest directory.
```

The line in question is here: https://github.com/NixOS/nixpkgs/blob/41e216c0ca66c83b12ab7a98cc326b5db01db646/nixos/modules/services/networking/dnsmasq.nix#L178

### Steps to reproduce

1. Enable shellcheck:

```nix
systemd.enableStrictShellChecks = true;
```

2. Enable dnsmasq:

```nix
services.dnsmasq.enable = true;
```

3. Rebuild

### Expected behaviour

Checks pass

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```text
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.2518.5900a0a8850c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/lnhgn73m0rdkzcm4a4pxs9l80bm7jkj8-nixos-25.11.2518.5900a0a8850c/nixos`
 ```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486291
