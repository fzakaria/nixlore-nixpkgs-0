From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eigen_5: unknown target install-doc on musl
Date: Mon, 01 Jun 2026 07:30:29 +0000
Message-ID: <526648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526648
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I'm getting the following error:

```
make: *** No rule to make target 'install-doc'.  Stop.
```

This can be solved by overriding as follows:

```
          eigen_5 = pkgsStatic.eigen_5.overrideAttrs (oldAttrs: {
            # nixpkgs post install does "install-doc" which fails on musl
            postInstall = "";
            outputs = [ "out" ];
          });
```

For some reason, the `install-doc` target is missing in the musl version of Eigen 5.

### Steps to reproduce

Assuming a package set defined as

```nix
          pkgsStatic = import nixpkgs {
            system = "x86_64-linux";
            crossSystem = {
              config = "x86_64-unknown-linux-musl";
            };
          };
```

Then `nix build pkgsStatic#eigen_5` is enough to trigger the bug.

### Expected behaviour

It should build the static version of Eigen 5.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260528.ec942ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/pmidden/.config/nix/nix.conf:/nix/store/j2rc2z2nfv6rfncvnfa9b8wxvjyvyjjv-plasma-workspace-6.6.5/etc/xdg/nix/nix.conf:/nix/store/qiq8caxqaq7l861ra0rzm9xhgxwmnc0m-kglobalacceld-6.6.5/etc/xdg/nix/nix.conf:/nix/store/1qdbg1pm35jg71vcn81pm4dfckrsfllr-baloo-6.26.0/etc/xdg/nix/nix.conf:/home/pmidden/.config/kdedefaults/nix/nix.conf:/home/pmidden/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/pmidden/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/pmidden/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/pmidden/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/p2hwi96xf5iwc719jspcn1c0dh3sn7rp-lix-2.95.2/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source`


### Notify maintainers

@nim65s @qbisi 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/526648
