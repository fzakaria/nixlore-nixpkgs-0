From: "TheDevMinerTV" <TheDevMinerTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hylafaxplus: doesn't expose faxsetup binary and tries to write to Nix store
Date: Sat, 13 Dec 2025 21:40:04 +0000
Message-ID: <470549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470549
X-GitHub-Login: TheDevMinerTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11, built from unstable)
- Unstable (26.05)

### Describe the bug

The Nix package for HylaFax+ does not expose the `faxsetup` binary. When manually finding the binary it tries to write to the Nix store.

### Steps to reproduce

1. `nix-shell -p hylafaxplus -p ghostscript`
2. `faxsetup` - should not get found in $PATH
5. `sudo "$(nix eval nixpkgs#hylafaxplus.outPath --raw)/spool/bin/faxsetup"`

### Expected behaviour

I can run `faxsetup` without having to manually find the binary and it shouldn't try to write to the Nix store.

### Screenshots

_No response_

### Relevant log output

```console
[nix-shell:/etc/nixos]$ faxsetup
bash: faxsetup: command not found
[nix-shell:/etc/nixos]$ sudo "$(nix eval nixpkgs#hylafaxplus.outPath --raw)/spool/bin/faxsetup"
[sudo] password for anna:

Setup program for HylaFAX (tm) 7.0.11.

Created for x86_64-pc-linux-gnu on Fri Apr 18 19:05:04 UTC 2025.

Reading cached parameters from  /nix/store/v7y2k16fp3xzpgwmznm0bcgis24bw6gv-hylafaxplus-7.0.11/spool/etc/setup.cache.

Checking system for proper client configuration.
Checking system for proper server configuration.
/nix/store/v7y2k16fp3xzpgwmznm0bcgis24bw6gv-hylafaxplus-7.0.11/spool/bin/faxsetup: line 952: /nix/store/v7y2k16fp3xzpgwmznm0bcgis24bw6gv-hylafaxplus-7.0.11/spool/etc/setup.tmp: Read-only file system
```

### Additional context

I plan on running a Fax -> Mastodon proxy at 39c3, which is why I looked into this in the first place.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 26.05 (Yarara), 26.05.20251211.2fbfb1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"home-manager-24.05.tar.gz, nixos"`
 - nixpkgs: `/nix/store/3x4zykgw2993df9a4l3dqcl7la79f4hf-source`

### Notify maintainers

@Yarny0 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/470549
