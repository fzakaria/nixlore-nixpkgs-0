From: "SimmyD" <SimmyD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.babeld: services.babeld.interfaces creates config wrong
Date: Sun, 10 Aug 2025 23:23:34 +0000
Message-ID: <432649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432649
X-GitHub-Login: SimmyD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

services.babeld.interfaces does not create a new line per config given.

```
  services.babeld.interfaces =
  {
    wg0 = {
      hello-interval = 5;
      split-horizon = "auto";
      type = "wired";
      ipv6 = "disable";
    };
  };
```

Creates 

```
[nix-shell:/var/run/frr]# cat /nix/store/2vlsxxz127z3g62lr3vpmw36irv6d5bc-babeld.conf
skip-kernel-setup true
interface wg0 hello-interval 5 ipv6 disable split-horizon auto type wired
```


### Steps to reproduce

1. create nixos config with :
```
  services.babeld.interfaces =
  {
    wg0 = {
      hello-interval = 5;
      split-horizon = "auto";
      type = "wired";
      ipv6 = "disable";
    };
  };
```

2. Check the config file created.


### Expected behaviour

Each config variable is on a different line.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

[nix-shell:/var/run/frr]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.807900.fc756aa6f5d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/4skzpi0aqn1cr5i8vn0yq5aph169cdq6-nixos-25.05/nixos`

### Notify maintainers

@mweinelt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/432649
