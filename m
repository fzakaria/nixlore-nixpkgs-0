From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?pkgs.formats.toml:_cryptic_=E2=80=9CError_writing_TOML:_unexpec?= =?utf-8?q?ted_primitive_type_=E2=80=A6=E2=80=9D_when_list_mixes_strings_a?= =?utf-8?q?nd_attrsets_(yj_backend)?=
Date: Tue, 21 Apr 2026 04:12:45 +0000
Message-ID: <511970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511970
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`pkgs.formats.toml { }.generate` fails when a list contains both strings and attrsets (encoded as TOML inline tables). This shape is valid TOML (e.g. Helix `languages.toml` uses it), but the current generator backend errors during the build.

This is a regression: the same example succeeds on an older nixpkgs rev.

### Steps to reproduce

Create a directory with this `flake.nix`:

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/b12141ef619e0a9c1c84dc8c684040326f27cdcc";

  outputs = { self, nixpkgs }:
    let
      system = "aarch64-darwin";
      pkgs = import nixpkgs { inherit system; };
    in {
      packages.${system}.default =
        (pkgs.formats.toml { }).generate "repro.toml" {
          a = [
            "bash-language-server"
            { name = "typescript-language-server"; except-features = [ "diagnostics" ]; }
          ];
        };
    };
}
```

Run:

`nix build -L .`

Build fails with:

```
repro.toml> Error writing TOML: unexpected primitive type: *struct { A []interface {} "toml:\"except-features\""; B string "toml:\"name\"" }
error: builder for '/nix/store/...-repro.toml.drv' failed with exit code 1;
```

### Expected behaviour

Build should succeed and write a TOML file equivalent to:

```toml
a = ["bash-language-server", { name = "typescript-language-server", except-features = ["diagnostics"] }]
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

https://github.com/NixOS/nixpkgs/pull/510585

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.1
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/user/.config/nix/nix.conf:/Users/user/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/d739a7g8397gk6c1k2vrcq6mym96hv0j-lix-2.95.1/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/qmqfjcv57sha8g976zqycdkvairb461j-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511970
