From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keepassxc: "Failed to authenticate with Quick Unlock: Polkit authorisation failed"
Date: Sun, 22 Nov 2026 19:18:29 +0000
Message-ID: <591817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591817
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

KeePassXC 2.8.0 [added a new Quick Unlock feature](https://keepassxc.org/blog/2026-10-21-2.8.0-released/).  This fails on NixOS with the error "Failed to authenticate with Quick Unlock: Polkit authorisation failed".

### Steps to reproduce

1.  Copy the below minimal reproducer into a `flake.nix` in an empty directory.
2.  Start the reproducer VM with `nix run`.
3.  Double-click the `keepass.kdbx` file on the desktop to open it.
4.  Unlock the database with the password `1234`.
5.  Lock the VM by pressing `Super`+`L`, or by clicking the application launcher in the bottom left of the screen, clicking the arrow in the bottom right of the menu that appears, then clicking "Lock".
6.  Click the ">" button to log back in again (no password required).
7.  Click the big green fingerprint button labelled "Unlock Database".
8.  See the big error message.

### Minimal reproducer
```nix
{
  inputs.nixpkgs.url = "https://releases.nixos.org/nixpkgs/nixpkgs-26.11pre1125912.93a9ed0a8660/nixexprs.tar.zst?narHash=sha256-tFvjrdir1xJuUxdmsv%2ByK9PiZ4IMnFCeT8z0iayTlso%3D";

  outputs =
    { nixpkgs, self }:
    let
      inherit (nixpkgs) lib;
    in
    {
      nixosConfigurations = builtins.mapAttrs (
        system: pkgs:
        lib.nixosSystem {
          modules = [
            (
              {
                modulesPath,
                lib,
                pkgs,
                ...
              }:
              {
                imports = [
                  "${modulesPath}/profiles/minimal.nix"
                  "${modulesPath}/virtualisation/qemu-vm.nix"
                ];

                system.stateVersion = lib.trivial.release;
                nixpkgs.hostPlatform = system;

                users.users.nixos = {
                  isNormalUser = true;
                  extraGroups = [ "wheel" ];
                  initialHashedPassword = "";
                  packages = [ pkgs.keepassxc ];
                };

                services.displayManager.sddm.enable = true;
                services.displayManager.autoLogin.user = "nixos";
                services.desktopManager.plasma6.enable = true;

                # Create an empty KeePass file on the desktop.
                systemd.services.keepassinit = {
                  script = ''
                    mkdir -p /home/nixos/Desktop
                    printf '1234\n1234\n' | ${pkgs.keepassxc}/bin/keepassxc-cli db-create --quiet --set-password /home/nixos/Desktop/keepass.kdbx
                    chown -R nixos:users /home/nixos/Desktop
                  '';
                  wantedBy = [ "multi-user.target" ];
                  serviceConfig.Type = "oneshot";
                };

                virtualisation.memorySize = 4096;
              }
            )
          ];
        }
      ) nixpkgs.legacyPackages;

      packages = builtins.mapAttrs (system: pkgs: {
        default = pkgs.writeShellScriptBin "runvm" ''
          set -euo pipefail

          TMPDIR="$(mktemp --directory --tmpdir nixos-minimal-vm.$$.XXXXX)"
          export TMPDIR
          trap 'rm -rf -- "$TMPDIR"' EXIT

          export NIX_DISK_IMAGE="$TMPDIR"/nixos.qcow2
          ${lib.getExe self.nixosConfigurations."${system}".config.system.build.vm}
        '';
      }) nixpkgs.legacyPackages;

      apps = builtins.mapAttrs (system: pkgs: {
        default = {
          type = "app";
          program = lib.getExe self.packages."${system}".default;
          meta.description = "Run the VM, then clear up any created storage";
        };
      }) nixpkgs.legacyPackages;
    };
}
```
### Expected behaviour

The database unlocks or provides a more useful/actionable error message for how to make the Quick Unlock feature work.

### Screenshots

https://github.com/user-attachments/assets/35e59a8e-9b1f-4350-9cfc-8be313d82638

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.63, NixOS, 26.11 (Zokor), 26.11.20261111.d4f25a3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/21znw7y9migznwlc8hbqyv8wjp0kz8ld-source`

### Notify maintainers

@SigmaSquadron, @ryand56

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
GitHub: https://github.com/NixOS/nixpkgs/issues/591817
