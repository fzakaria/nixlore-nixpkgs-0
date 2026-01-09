From: "sokai" <sokai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fail2ban: "sshd-filter" is outdated, which triggers (wrong) warning in "aggressive" mode
Date: Fri, 09 Jan 2026 16:12:36 +0000
Message-ID: <478454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478454
X-GitHub-Login: sokai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Hey maintainers!

Today I (w/ help from a fail2ban maintainer) _stumbled_ over the fact that the current `sshd-filter` is not up-to-date (= is not in sync w/ the fail2ban master version). – Detail can be found at [this discussion comment](https://github.com/fail2ban/fail2ban/discussions/4132#discussioncomment-15455976).

This differences produce the filter warning `WARNING Determined IP using DNS Lookup: connection = {'$IPv4', $IPv6'}` if the affected `sshd-filter` runs in `aggressive` mode.

I have _no clue_ how to solve this, _but_ I saw two OpenSSH patches in the current `package.nix` (stable version) which may cause this(?): https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/fa/fail2ban/package.nix#L52-L63

FYI, the _solution_ (_missing bits_) seems this: https://github.com/fail2ban/fail2ban/issues/4004#issuecomment-2930997430

Thanks in advance and KR!

### Steps to reproduce

```nix
services.fail2ban = {
  enable = true;
  jails.sshd.settings.mode = "aggressive";
};
````

### Expected behaviour

No systemd-journald log entries/warning

### Relevant log output

```console
[systemd-journald: sshd.service]
Jan 07 14:41:57 myhost sshd[818]: Timeout before authentication for connection from $REMOTEIPv4 to $IPv4, pid = 271822
Jan 07 14:41:57 myhost sshd[818]: srclimit_penalise: ipv4: new $REMOTEIPv4/32 deferred penalty of 10 seconds for penalty: exceeded LoginGraceTime

[systemd-journald: fail2ban.service]
Jan 07 14:41:57 myhost fail2ban.filter[271682]: WARNING Determined IP using DNS Lookup: connection = {'$IPv4', $IPv6'}
Jan 07 14:41:57 myhost fail2ban.filter[271682]: INFO [sshd] Ignore $IPv6 by ignoreself rule
Jan 07 14:41:57 myhost fail2ban.filter[271682]: INFO [sshd] Ignore $IPv4 by ignoreself rule
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.56-hardened1, NixOS, 25.11 (Xantusia), 25.11.20260107.d351d06`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/l04691r5xf6gj386nd8qqigdk29is7yd-source`

### Notify maintainers

@lovek323 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/478454
