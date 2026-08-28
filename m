From: "coder0x6675" <coder0x6675@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/programs.proxychains: incorrect assertion prevents certain options
Date: Fri, 28 Aug 2026 14:15:08 +0000
Message-ID: <557400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557400
X-GitHub-Login: coder0x6675
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

There is an assertion in the module that is incorrectly implemented:

``` nix
assertions = lib.singleton {
  assertion = cfg.chain.type != "random" && cfg.chain.length == null;
  message = ''
    Option `programs.proxychains.chain.length`
    only makes sense with `programs.proxychains.chain.type` = "random".
  '';
};
```

Any time you set `type = "random"` (regardless of `length`, even `null`), the first clause is `false`, so the whole assertion is `false` and it fails.

I suspect the intended logic is: fail when length is set (non-null) but `type` is not `"random"`. The correct assertion should be something like:

``` nix
nix assertion = cfg.chain.length == null || cfg.chain.type == "random";
```

### Steps to reproduce

Add the following to configuration:

```nix
programs.proxychains = {
  enable = true;
  chain.type = "random";
};
```

It results in an assertion error.

### Expected behaviour

`chain.type` should be settable to `"random"`, as indicated by the enum type of the option.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8-zen1, NixOS, 26.11 (Zokor), 26.11.20260817.ec2d622`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/ab93n7qqycnn3xfdnav0wnqqigvddd5r-source`

### Notify maintainers

@sorki 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557400
