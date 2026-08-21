From: "eternasuno" <eternasuno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obscura: add aarch64-darwin and x86_64-darwin support
Date: Fri, 21 Aug 2026 11:33:44 +0000
Message-ID: <555031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555031
X-GitHub-Login: eternasuno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The `obscura` package in nixpkgs currently only supports Linux, even though Obscura upstream supports macOS and provides support for both Apple Silicon and Intel Macs.

The current package declares only:

```nix
platforms = [
  "x86_64-linux"
  "aarch64-linux"
];
````

In addition, `pkgs/by-name/ob/obscura/librusty_v8.nix` currently only provides prebuilt `rusty_v8` archive hashes for:

```
x86_64-linux
aarch64-linux
```

and rejects other platforms as unsupported.

As a result, `pkgs.obscura` cannot currently be evaluated on Darwin even though the upstream project supports macOS.

It would be useful to add support for:

* `aarch64-darwin`
* `x86_64-darwin`

Upstream repository:

[https://github.com/h4ckf0r0day/obscura](https://github.com/h4ckf0r0day/obscura)

### Steps to reproduce

1. Use nixpkgs on an `aarch64-darwin` system.
 
2. Run:
```console
   nix shell nixpkgs#obscura
````

3. Nix refuses to evaluate the package because `aarch64-darwin` is not present in `package.meta.platforms`.

### Expected behaviour

`pkgs.obscura` should be available on the Darwin platforms supported by upstream, in particular `aarch64-darwin` and, if feasible, `x86_64-darwin`.

### Screenshots

_No response_

### Relevant log output

```console
error:
       … in the condition of the assert statement
         at /nix/store/31w94yhfpllma9jnlgavjkzsfs548ijx-source/lib/customisation.nix:417:13:
          416|           drvPath =
          417|             assert condition;
             |             ^
          418|             drv.drvPath;

       … while evaluating the attribute 'handled'
         at /nix/store/31w94yhfpllma9jnlgavjkzsfs548ijx-source/pkgs/stdenv/generic/check-meta.nix:769:9:
          768|         valid = "no";
          769|         handled = handle {
             |         ^
          770|           inherit attrs meta;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'obscura-0.2.0' in /nix/store/31w94yhfpllma9jnlgavjkzsfs548ijx-source/pkgs/by-name/ob/obscura/package.nix:69 because it is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [
           {
             abi = {
               abi = "n32";
             };
             cpu = {
               bits = 64;
               family = "mips";
             };
           }
         ]

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
```

### Additional context

Upstream supports macOS on both Apple Silicon and Intel Macs.

The current nixpkgs package is built from source with `buildRustPackage`, so this appears to be a matter of extending the existing package rather than introducing a separate binary package.

One current blocker is the package-local `librusty_v8.nix`, which only contains hashes for Linux:

```nix
hashes = {
  x86_64-linux = "...";
  aarch64-linux = "...";
};
````

Other platforms currently result in:

```
throw "librusty_v8: unsupported platform ${stdenv.hostPlatform.system}"
```

Adding Darwin support may therefore require:

* adding the corresponding `rusty_v8` prebuilt archive hashes for `aarch64-darwin` and `x86_64-darwin`;
* enabling those platforms in `obscura`'s `meta.platforms`;
* adding any Darwin-specific build dependencies or frameworks if required.

This is not necessarily only a `meta.platforms` change because the current `librusty_v8.nix` explicitly restricts the supported platforms.


### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/31w94yhfpllma9jnlgavjkzsfs548ijx-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@dhogenson

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555031
