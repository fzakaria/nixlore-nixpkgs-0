From: "sh4k095" <sh4k095@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tuxedo-drivers: incompatibility with unstable?
Date: Thu, 15 Jan 2026 15:13:43 +0000
Message-ID: <480391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480391
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I am on a Tuxedo laptop and make use of the `tuxedo-hardware` NixOS module. My configuration used to build with no issue on 25.05. After a `flake update` I get this error upon evaluation:

```
… while calling the 'any' builtin
         at /nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source/nixos/modules/hardware/tuxedo-drivers.nix:98:8:
           97|       lib.mkIf
           98|       (lib.any (v: v != null) cfg.settings)
             |        ^
           99|       (pkgs.writeTextDir "etc/udev/rules.d/90-tuxedo.rules" (

       … while evaluating the second argument passed to builtins.any

       error: expected a list but found a set: { charging-priority = «thunk»; charging-profile = «thunk»; fn-lock = «thunk»; }
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/sh4k0/.repos/nixcfg#nixosConfigurations."erebus".config.system.build.toplevel' --no-link --show-trace' returned non-zero exit status 1.
```

This is the current version of my flake.lock (with which my configuration builds successfully):
```
    "nixpkgs": {
      "locked": {
        "lastModified": 1766309749,
        "narHash": "sha256-3xY8CZ4rSnQ0NqGhMKAy5vgC+2IVK0NoVEzDoOh4DA4=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "a6531044f6d0bef691ea18d4d4ce44d0daa6e816",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```

Please let me know how I can further assist in helping with the issue.

### Steps to reproduce

Picking my repo as an example:

1. Clone it: https://git.mittelab.org/sh4k0/nixcfg
2. `nix flake update`
3. `sudo nixos-rebuild switch --flake /path/to/repo#erebus --show-trace`

### Expected behaviour

The system builds successfully.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251221.a653104`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/1ny7brxnqbx6xilj7mjdlinzpb5a1s3i-source`

### Notify maintainers

@aprl @blanky0230 @Keksgesicht @xaverdh @XBagon @wetisobe 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/480391
