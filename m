From: "C4n4m1" <C4n4m1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs: segmentation fault
Date: Sun, 12 Jul 2026 21:55:56 +0000
Message-ID: <541216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541216
X-GitHub-Login: C4n4m1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

**All nodejs related command generate a segmentation fault.**
This happens when stable channel moved from nodejs v24.15.0 to v24.16.0

For the package itself , I can use the unstable  channel or use the hash of the v24.15.0 .
But a **second bug as a consequence of the first one** is that all packages whose build script use nodejs can't be built.
A seg fault is coming from npm commands . *eg : obsidian, vesktop* .

For now I failed to modify the version of nodejs used to build packages.

### Steps to reproduce

install nodejs from nixpkgs 

```nix
  environment.systemPackages = with pkgs; [
    # ...
    nodejs
    # ...
  ]
```


### Expected behaviour

[nix-shell:~/dotfiles/nix]$ node
Segmentation fault         node

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.05 (Yarara), 26.05.20260708.74cc63f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/5qw3x95j9knvxpadiw4ichgzcr44dq2q-source`

### Notify maintainers
@aduh95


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
GitHub: https://github.com/NixOS/nixpkgs/issues/541216
