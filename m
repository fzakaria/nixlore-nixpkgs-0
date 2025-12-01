From: "Zeor-Xain" <Zeor-Xain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: davinci-resolve: Don't launch after installed
Date: Mon, 01 Dec 2025 22:41:18 +0000
Message-ID: <466962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466962
X-GitHub-Login: Zeor-Xain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Davinci-resolve don't launch.
```
❯ davinci-resolve 
bwrap: setting up uid map: Permission denied
```
### Steps to reproduce

NIxpkgs 2.34.4 installed on Ubuntu 24.04 with [multi-user ](https://nixos.org/download/) by:
```
❯ sh <(curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install) --daemon
```
Allow unfree:
```
❯ mkdir -p ~/.config/nixpkgs

❯ cat << 'EOF' > ~/.config/nixpkgs/config.nix
{
  allowUnfreePredicate = pkg: builtins.elem (builtins.parseDrvName pkg.name).name [
    "davinci-resolve"
  ];
}
EOF
```
Install davinci-resolve:
```
❯ nix-env -iA nixpkgs.davinci-resolve
```
Try launch davinci:
```
❯ davinci-resolve 
bwrap: setting up uid map: Permission denied
```
### Expected behaviour

To launch davinvi-resolve

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
❯ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-36-generic, Ubuntu, 24.04.3 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/gxl9rdqy37rhfxqcxvw0xm7n3gljsp8h-nixpkgs/nixpkgs`
```
### Notify maintainers

@amarshall @orivej @XBagon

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
GitHub: https://github.com/NixOS/nixpkgs/issues/466962
