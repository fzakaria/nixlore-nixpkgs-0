From: "decipheredsystems" <decipheredsystems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ms-vscode.cpptools: Extension Fails with "Error: EROFS: read-only file system, chmod .../bin/cpptools-srv2"
Date: Thu, 26 Nov 2026 15:35:34 +0000
Message-ID: <593691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593691
X-GitHub-Login: decipheredsystems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Open a C++ project in vscode with the ms-vscode.cpptools extension installed and see the following in the Extension Host output window:

> 2026-11-21 22:54:26.328 [error] Activating extension ms-vscode.cpptools failed due to an error:
> 2026-11-21 22:54:26.328 [error] Error: EROFS: read-only file system, chmod '/home/user/.vscode/extensions/ms-vscode.cpptools/bin/cpptools-srv2'

### Steps to reproduce

1. Install VSCode
2. Install msvscode-cpptools
3. Open a file with .c or .cpp file extension
4. Ctrl + Shift + P and select "Show Running Extensions" (Notice C/C++ stuck in Activating mode)
5. Ctrl + Shift + P and select "Show Output Channels" (Select "Editor End of Line"; the "Extension Host" is missing because C/C++ perpetually remains in the "Activating..." status)
6. Filter for "cpp" in the filter bar

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/2786a2a72088ecf32aea5b3ec52099e6a7cff78f";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
    in
    {
      devShells = {
        ${system}.default =
	  let
	    pkgs = import nixpkgs { system = system; config.allowUnfree = true; };
	  in
            pkgs.mkShell {
	      packages = [
                pkgs.vscode
                pkgs.vscode-extensions.ms-vscode.cpptools
	      ];
	    };
      }; # devShells
    };
}
```

### Expected behaviour

The extension should be able to execute: "~/.vscode/extensions/ms-vscode.cpptools/bin/cpptools-srv2" and finish activating.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

A similar issue has happened previously: https://github.com/NixOS/nixpkgs/issues/311425.

The solution was to add a chmod line to the postPatch function.
    # Patching binaries
    chmod +x bin/cpptools bin/cpptools-srv bin/cpptools-wordexp debugAdapters/bin/OpenDebugAD7

The solution is as simple as adding "bin/cpptools-srv2" to the command in postPatch and adding a patchelf line to postFixup for the new binary. I've made and tested the fix locally and will be submitting a PR after creating the issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.11 (Zokor), 26.11.20261121.2786a2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/qbr8hmkwvspln5nbs1qch660cfba6a1z-source`

### Notify maintainers

@jraygauthier
@StarGate01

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
GitHub: https://github.com/NixOS/nixpkgs/issues/593691
