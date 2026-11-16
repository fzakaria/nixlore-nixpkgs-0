From: "natsukagami" <natsukagami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swiftPackages/sourcekit-lsp: Doesn't detect the Swift toolchain since it doesn't come with clang/clangd
Date: Mon, 16 Nov 2026 13:51:47 +0000
Message-ID: <589027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/589027
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`sourcekit-lsp` requires a swift toolchain to also have clang and clangd binaries in the same path.
See: https://github.com/swiftlang/sourcekit-lsp/blob/1c9871b3a0c96232d3a4db8399913198395c4303/Sources/BuildServerIntegration/SwiftPMBuildServer.swift#L237-L242
https://github.com/swiftlang/sourcekit-lsp/blob/1c9871b3a0c96232d3a4db8399913198395c4303/Sources/ToolchainRegistry/ToolchainRegistry.swift#L273

I ended up having to point it to a `symlinkJoin` of swift, swiftpm and clang-tools for it to finally recognize the toolchain

### Steps to reproduce

Create a minimal swiftPM package (`swift package init --type tool` should do). Start e.g. vscode with the Swift extension in the package, inside e.g. `nix develop` with `swift` and `swiftpm`. Watch it fail to even compile `Package.swift`.

 Some `cannotDetermineHostToolchain` should appear in `~/.sourcekit-lsp/logs`.

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/d4f25a3e562008648d45bcf2d70bcc7422cad84e"; # nixos-unstable at the time 

  outputs =
    { nixpkgs, ... }:
    let
      forAllSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
    in
    {
      devShells = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            buildInputs = with pkgs.swiftPackages; [
              swift
              swiftpm
              sourcekit-lsp
              # does not matter even if clang/clang-tools are here.
            ];
          };
        }
      );
    };
}
```

### Expected behaviour

sourcekit-lsp should work with its own toolchain

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.3, NixOS, 26.11 (Zokor), 26.11.20261107.f4a03c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/02h6ym8j8qvxpjps56n9gx4gxqpg26a0-source`

### Notify maintainers

@reckenrode 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/589027
