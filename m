From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/nordvpn: add meshnet support
Date: Tue, 20 Oct 2026 13:49:19 +0000
Message-ID: <576413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576413
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Adds `libtelio` and `libdrop` inside the `nordvpn` directory rather than as standalone packages.
  nordvpn-linux's [lib-versions.env](https://github.com/NordSecurity/nordvpn-linux/blob/main/lib-versions.env) pins exact versions, so an independent,
  automated bump of either library could silently desync from the
  bindings nordvpn expects. Keeping them local keeps that version a
  hand-maintained property of the consumer, with no risk of a name
  collision against an unrelated standalone package either.
- Patches nordvpn-linux across `nordvpnd`, `norduserd`, and
  `nordfileshare` to:
  - add a `--hosts-readonly` flag, which prevents `nordvpnd` from
    writing to `/etc/hosts`
  - chown the `norduserd`/`nordfileshare` sockets to the `nordvpn`
    group with permissions `0660`, letting the unprivileged nordvpnd reach them
  - upstream *declined* the `--hosts-readonly flag`, citing a UX
    cost from losing automatic hostname resolution for peers. See
    NordSecurity/nordvpn-linux#1648.
- Adds `nordlynx` to trusted interfaces.
- Adds module tests covering the patched socket permissions, the
  trusted-interface rule, and a non-member user's inability to reach
  a group-gated `norduserd` (ty @novalkun).

Assisted-by: Claude Code (Claude Opus 5.5)

## Manual Verification

**configuration.nix**
```nix
{
  pkgs,
  lib,
  ...
}:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  networking.firewall.enable = true;
  #networking.firewall.checkReversePath = "loose";

  services.xserver.enable = true;
  services.displayManager.gdm.enable = true;
  services.desktopManager.plasma6.enable = true;

  services.timesyncd.enable = lib.mkForce true;
  services.timesyncd.servers = [
    "time.google.com"
    "pool.ntp.org"
  ];

  networking.hosts = {
    "1.2.3.4" = [ "my-alias" ];
  };

  services.nordvpn = {
    enable = true;
  };

  virtualisation.vmVariant = {
    virtualisation = {
      memorySize = 8192;
      cores = 3;
    };
  };
  users.groups.alice = { };
  users.users.alice = {
    isNormalUser = true;
    password = "alice";
    group = "alice";
    extraGroups = [
      "wheel"
      "nordvpn"
    ];
    shell = pkgs.bash;
    home = "/home/alice";
    createHome = true;
    packages = with pkgs; [
      dunst
      firefox
      libnotify
      nftables
      socat
      tmux
      tree
      vim
    ];
  };
  system.stateVersion = "24.11"; # Did you read the comment?
}
```
```bash
nixos-rebuild build-vm \
  -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/refs/pull/576413/head.tar.gz \
  -I nixos-config=./path/to/configuration.nix
```
**SSH-related configuration**
```nix
  # SSH only over NordVPN.
  # Since we have nordlynx inside trusted interfaces,
  # we don't need to open port 22.
  services.openssh = {
    enable = true;
    openFirewall = false;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  users.users.<user>.openssh.authorizedKeys.keys = [
    "ssh-rsa ABCDE alice@nixos (meshnet: my-alias)"
  ];
```
Test protocol found in a [below comment](https://github.com/NixOS/nixpkgs/pull/576413#issuecomment-6859488078).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576413
base-commit: 649b6107c4ab0a7c649dbade448cc11a7e8d3658
