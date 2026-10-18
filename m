From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: --store-path ./result loses ./ prefix and fails with "selector 'result' matches no derivations"
Date: Sun, 18 Oct 2026 18:06:04 +0000
Message-ID: <575690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575690
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The `--store-path` option of `nixos-rebuild-ng` is lovely but the python pathlib turns `./result` into `result` which it then tries to interpret as a 

### Steps to reproduce

```bash
$ nixos-rebuild build
$ nixos-rebuild --store-path ./result --sudo switch --no-reexec
building the system configuration...
[sudo] password for n8henrie:
error: selector 'result' matches no derivations
Command 'sudo nix-env -p /nix/var/nix/profiles/system --set result' returned non-zero exit status 1.
```

### Minimal reproducer

```nix
As per above
```

### Expected behaviour

It would be nice to have `./result` be accepted (as opposed to minimal workaround `$(realpath ./result)`; it seems incorrect for it to be interpreted as a derivation.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This was actually picked up by ChatGPT Astra prior to me running into it in the wild.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.11 (Zokor), 26.11.20261011.7fd4004`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `""`
 - channels(n8henrie): `""`
 - nixpkgs: `/nix/store/r5l65vg4gi4dnx54zkwagfb8jmlqniy5-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/575690
