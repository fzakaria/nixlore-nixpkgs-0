From: "hfxbse" <hfxbse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualisation: nixos-container fails to start with private users enabled when build as VM
Date: Sat, 11 Oct 2025 22:52:38 +0000
Message-ID: <451167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451167
X-GitHub-Login: hfxbse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When `containers.<name>.privateUsers` is set to "pick" or any numeric value, the container fails to start. This appears to be caused by the module appending ":idmap" to bind-mount paths when private users are enabled. Disabling private users but manually adding the same ":idmap" suffix to a separate bind mode produces the same failure.

### Steps to reproduce

Given this minimal configuration:
```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      lib = nixpkgs.lib;
    in

    {
      nixosConfigurations.container-test = lib.nixosSystem {
        inherit system;
        modules = [
          {
            services.getty.autologinUser = "root";
            system.stateVersion = "25.11";
            
            # The actual container configuration
            containers.test = {
              autoStart = true;
              privateUsers = "pick";  # This option does not work as expected
              config.system.stateVersion = "25.11";
            };
          }
        ];
      };
    };
}
```
Build an VM by running `nixos-rebuild build-vm --flake .#container-test` and executing it afterwards.

### Expected behaviour

The container starts correctly with private users enabled.

### Screenshots

_No response_

### Relevant log output
```console
Oct 11 22:29:32 nixos systemd-nspawn[918]: ░ Spawning container test on /var/lib/nixos-containers/test.
Oct 11 22:29:32 nixos systemd-nspawn[929]: Selected user namespace base 1492320256 and range 65536.
Oct 11 22:29:32 nixos systemd-nspawn[929]: Failed to map ids for bind mount /var/lib/nixos-containers/test/nix/store: Invalid argument
Oct 11 22:29:32 nixos systemd[1]: container@test.service: Main process exited, code=exited, status=1/FAILURE
Oct 11 22:29:32 nixos systemd[1]: container@test.service: Failed with result 'exit-code'.
Oct 11 22:29:32 nixos systemd[1]: Failed to start Container 'test'.
Oct 11 22:29:32 nixos systemd[1]: container@test.service: Scheduled restart job, restart counter is at 5.
Oct 11 22:29:32 nixos systemd[1]: container@test.service: Start request repeated too quickly.
Oct 11 22:29:32 nixos systemd[1]: container@test.service: Failed with result 'exit-code'.
Oct 11 22:29:32 nixos systemd[1]: Failed to start Container 'test'.
```
### Additional context

Issue #419007 states that the ":idmap" suffix is required to obtain correct permissions for bind mounts inside the container.

The only other information I was able to find that might be related is this [issue for systemd nspawn itself](https://github.com/systemd/systemd/issues/38603) as well as one about the general topic user namespaces #57083.

Another WIP container module implementation mentioned in https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-2564755036 seems to have the same issue [using `noidmap` for the store instead](https://github.com/fpletz/nixos-nspawn/blob/33e7c1a1d52ea707c0fde48b4f28e66be17170c0/modules/host.nix#L246).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.51, NixOS, 25.11 (Xantusia), 25.11.20251009.0b4defa`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `not found`

### Notify maintainers

@jbgi

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/451167
