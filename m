From: "kryzar" <kryzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: restic: fusermount not found in $PATH
Date: Tue, 03 Nov 2026 05:01:03 +0000
Message-ID: <582550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582550
X-GitHub-Login: kryzar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`restic mount` fails as `fusermount` is not available in the `$PATH`, even when `fuse` is one of the system packages. Note that both `restic` and `fuse` are installed as system packages through `/etc/nixos/configuration.nix`.

### Steps to reproduce

Run `restic mount .` in an empty directory with appropriate access rights:

```
/tmp/mnt ❯ restic mount .
repository [REDACTED] opened (version 1)
[0:02] 100.00%  51 / 51 index files loaded
fusermount: exec: "fusermount": executable file not found in $PATH
/tmp/mnt ❯ fusermount3 
/nix/store/ybqyxhapc08wpypw8adgf2s29anl65qa-fuse-3.18.2-bin/bin/fusermount3: missing mountpoint argument
```

### Minimal reproducer

```nix

```

### Expected behaviour

`restic` should mount the directory in the working directory.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.59, NixOS, 26.11 (Zokor), 26.11.20261101.0bb2eed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/x85g4cmcjva68vjxn3wr5j3mabvx0jk4-source`

### Notify maintainers

@mbrgm @djds @dotlambda @ryan4yin

Thank you!

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582550
