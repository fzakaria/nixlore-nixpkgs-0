From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/command-not-found: doesn't work for nushell
Date: Mon, 15 Jun 2026 17:44:19 +0000
Message-ID: <532042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532042
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`command-not-found` doesn't work with nushell

The hook is missing

### Steps to reproduce

1. `flake.nix`
    ```nix
    {
      description = "command-not-found hook missing for nushell reproduction";
    
      inputs.nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.xz"; # link required to get the `programs.sqlite` database
    
      outputs = { self, nixpkgs }: let
        system = "x86_64-linux"; # dirty
        pkgs = import nixpkgs { inherit system; };
    
        nixos = pkgs.nixos {
          nixpkgs.hostPlatform = system;
          system.stateVersion = "24.05"; # whatever
          programs.command-not-found.enable = true;
        };
        
        cnf = pkgs.lib.findFirst (p: p.name == "command-not-found") null nixos.config.environment.systemPackages;
      in {
        devShells.${system}.default = pkgs.mkShell {
          buildInputs = [
            cnf
            pkgs.bashInteractive
            pkgs.nushell
          ];
          shellHook = nixos.config.programs.bash.interactiveShellInit;
        };
      };
    }
    ```
2. 
    ```console
    $ nix develop -c command-not-found hello
    
    The program 'hello' is not in your PATH. It is provided by several packages.
    You can make it available in an ephemeral shell by typing one of the following:
      nix-shell -p fltk
      nix-shell -p fltk_1_4
      nix-shell -p haskellPackages.hello
      nix-shell -p hello
      nix-shell -p mbedtls
      ...
    ```
3. 
    ```console
    $ nix develop -c bash -i
    
    [nix-shell]$ hello
    The program 'hello' is not in your PATH. It is provided by several packages.
    You can make it available in an ephemeral shell by typing one of the following:
      nix-shell -p fltk
      nix-shell -p fltk_1_4
      nix-shell -p haskellPackages.hello
      nix-shell -p hello
      nix-shell -p mbedtls
      ...
    ```
4. 
    ```console
    $ nix develop -c nu
    
    > hello
    Error: nu::shell::external_command
    
      × External command failed
       ╭─[entry #1:1:1]
     1 │ hello
       · ──┬──
       ·   ╰── Command `hello` not found
       ╰────
      help: `hello` is neither a Nushell built-in or a known external command
    ```

### Expected behaviour

A working `command-not-found` for nushell

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

- https://github.com/NixOS/nixpkgs/tree/nixos-unstable/nixos/modules/programs/command-not-found
- https://discourse.nixos.org/t/nushell-as-default-shell/68609/3?u=malix
- [ ] #193880

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.0.10-cachyos-lto, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Determinate Nix 3.21.0) 2.34.6`
- channels(root): `""`
- nixpkgs: `/nix/store/qbddvhp9mjj2d9r2zn8bdqd9bpk2ml92-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/532042
