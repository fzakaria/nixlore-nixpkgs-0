From: "JanLikar" <JanLikar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-copilot-cli: versionCheckPhase error
Date: Wed, 01 Apr 2026 08:30:29 +0000
Message-ID: <505644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505644
X-GitHub-Login: JanLikar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When attempting to use the package in a devShell I get an error during versionCheckPhase.

The binary itself seems to work when I call it using its Nix store path.

### Steps to reproduce

Run `nix develop` on Ubuntu 24.04 (quite possibly other distros as well) with the following `flake.nix`:

``` nix
{
  description = "";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }: 
    flake-utils.lib.eachDefaultSystem (system:
        let
            pkgs = import nixpkgs { system = "x86_64-linux"; config.allowUnfree = true; };

        in {
            devShells = {
                default = pkgs.mkShell {
                    buildInputs = [pkgs.github-copilot-cli];
                };
            };
	});
}
```

### Expected behaviour

The package should get installed correctly.

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/n3h3fflwb0z2arwdac3cw1scsnrz9mib-github-copilot-cli-1.0.12.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/aw605n6bsni0mbjnklrhws09v1lqjng8-github-copilot-cli-1.0.12
       Last 25 log lines:
       > setting interpreter of /nix/store/aw605n6bsni0mbjnklrhws09v1lqjng8-github-copilot-cli-1.0.12/bin/copilot
       > searching for dependencies of /nix/store/aw605n6bsni0mbjnklrhws09v1lqjng8-github-copilot-cli-1.0.12/bin/copilot
       > auto-patchelf: 0 dependencies could not be satisfied
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > Did not find version 1.0.12 in the output of the command /nix/store/aw605n6bsni0mbjnklrhws09v1lqjng8-github-copilot-cli-1.0.12/bin/copilot --version
       > Failed to extract bundled package: Error: EACCES: permission denied, mkdir '"'
       >     at async Object.mkdir (node:internal/fs/promises:861:10)
       >     at async jh (sea-loader.js:8:54445)
       >     at async Gh (sea-loader.js:8:56554) {
       >   errno: -13,
       >   code: 'EACCES',
       >   syscall: 'mkdir',
       >   path: '"'
       > }
       > Did not find version 1.0.12 in the output of the command /nix/store/aw605n6bsni0mbjnklrhws09v1lqjng8-github-copilot-cli-1.0.12/bin/copilot --help
       > Failed to extract bundled package: Error: EACCES: permission denied, mkdir '"'
       >     at async Object.mkdir (node:internal/fs/promises:861:10)
       >     at async jh (sea-loader.js:8:54445)
       >     at async Gh (sea-loader.js:8:56554) {
       >   errno: -13,
       >   code: 'EACCES',
       >   syscall: 'mkdir',
       >   path: '"'
       > }
       For full logs, run:
         nix log /nix/store/n3h3fflwb0z2arwdac3cw1scsnrz9mib-github-copilot-cli-1.0.12.drv
error: Cannot build '/nix/store/rn66sa8n9jvfxblji2w90ilicc14azsm-nix-shell-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qp1319fd7h64a67ijzmw9a2ry7bd8rq4-nix-shell-env
error: Build failed due to failed dependency
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0-19-generic, Ubuntu, 24.04.4 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/cpwpjm4w4nadpajf3fv9lwxkb0dypfgp-nixpkgs/nixpkgs`


### Notify maintainers

@dbreyfogle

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
GitHub: https://github.com/NixOS/nixpkgs/issues/505644
