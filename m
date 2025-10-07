From: "ViktorJannicke" <ViktorJannicke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode.extensions.ms-dotnettools.csdevkit: VSCode Debugger not working/available
Date: Tue, 07 Oct 2025 22:13:09 +0000
Message-ID: <449679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449679
X-GitHub-Login: ViktorJannicke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When trying to debug a .NET C# project using the built in vscode debugger the project builds but is followed by an immediate error pop-up window complaining about now finding the debugger of type coreclr.

After doing some research I found that apparently the nix package does not contain/package the debugger.

It fetches the  roslyn-copilot runtime dependency but not the debugger dependency.

### Steps to reproduce

In my case I have setup vscode via home manager. 
And a flake for a dotnet devShell.
Starting vscode and trying to debug a dotnet project as described before a popup appears complaining about not finding a debugger of type coreclr.

vscode - home manager:
``` nix
{ config, pkgs, lib, ... }:
let
  # shared across profiles
  baseExtensionsRelease = with pkgs.vscode-extensions; [
    github.copilot
    github.copilot-chat
    yzhang.markdown-all-in-one
    rooveterinaryinc.roo-cline
    mkhl.direnv
  ];

  # profile-specific extensions
  csharpExtensions = with pkgs.vscode-extensions; [
    ms-dotnettools.vscode-dotnet-runtime
    ms-dotnettools.csharp
    ms-dotnettools.csdevkit
  ];

  # helper to create a profile from base + extras (now only handles extensions)
  mkProfile = extra: {
    userSettings = {
      "github.copilot.nextEditSuggestions.enabled" = true;
      "gitlens.ai.model" = "vscode";
      "gitlens.ai.vscode.model" = "copilot:gpt-4.1";
    };
    extensions = lib.unique (baseExtensionsRelease ++ extra);
  };
in
{
  programs.vscode = {
    enable = true;
    mutableExtensionsDir = true;
    profiles = {
      default = {
        enableUpdateCheck = false; # Disable VSCode self-update and let Home Manager to manage VSCode versions instead.
        enableExtensionUpdateCheck = false; # Disable extensions auto-update and let nix4vscode manage updates and extension
      } // mkProfile [];
      csharp  = mkProfile csharpExtensions;
    };
  };
}
```

dotnet devShell flake:
``` nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs =
    inputs@{ self, ... }:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "aarch64-darwin"
        "x86_64-darwin"
        "x86_64-linux"
      ];

      perSystem =
        { pkgs, ... }:
        {
          devShells = {
            default =
              let
                dotnet = (
                  with pkgs.dotnetCorePackages;
                  combinePackages [
                    sdk_9_0-bin
                    sdk_8_0-bin
                  ]
                );
              in
              pkgs.mkShell {
                #nativeBuildInputs = with pkgs; [
                #  dotnetCorePackages.sdk_7_0
                #];

                packages = [ dotnet ] ++ (with pkgs; [ blueprint-compiler ]);

                DOTNET_PATH = "${dotnet}/bin/dotnet";
                DOTNET_ROOT = "${dotnet}/share/dotnet";

                nativeBuildInputs =
                  with pkgs;
                  [
                    # aot
                    nix-ld
                  ];

                NIX_LD_LIBRARY_PATH =
                  with pkgs;
                  lib.makeLibraryPath (
                    [
                      # aot
                      stdenv.cc.cc
                    ]
                  );
                LD_LIBRARY_PATH =
                  with pkgs;
                  lib.makeLibraryPath (
                    [
                      # aot
                      stdenv.cc.cc
                      # libskiasharp
                      fontconfig
                      xorg.libX11
                      xorg.libICE
                      xorg.libSM
                      libGL
                      gtk4
                      libadwaita
                    ]);
                NIX_LD = "${pkgs.stdenv.cc.libc_bin}/bin/ld.so";
                #DOTNET_BIN = "${pkgs.dotnetCorePackages.sdk_7_0}/bin/dotnet";
              };
          };
        };
    };
}
```


### Expected behaviour

.NET C# application starts and the debugger attaches to the application, showing debug logs and allowing to debug the call stack and the runtime state of variables.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

╰─❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`


### Notify maintainers

@GGG-KILLER 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449679
