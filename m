From: "jpalharini" <jpalharini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dhcpcd: bridge with `useDHCP = true` gets no lease when `networking.useDHCP = true`
Date: Mon, 30 Nov 2026 13:37:04 +0000
Message-ID: <595565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595565
X-GitHub-Login: jpalharini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.11)

### Describe the bug

Using the default networking module (no `Networkd`), a bridge that has `networking.interfaces.<name>.useDHCP = true` gets no DHCP lease if the global networking.useDHCP is true (the default).

By default, `dhcpcd` ignores the bridge. For it to pick it up, it either needs the interface added to the `allowinterfaces` directive or have the `interface <interface>` line in the `dhcpcd.conf` file.

### Steps to reproduce

1. Leave `networking.useDHCP`, `networking.useNetworkd` and `networking.dhcpcd.enable` set to their defaults.
2. Add a bridge with one member, and set `useDHCP` on both:
```nix
networking = {
  bridges.br0.interfaces = [ "lan0" ];
  interfaces = {
    lan0.useDHCP = false;
    br0.useDHCP = true;
  };
};
```
3. Activate the configuration. `lan0` and `br0` should be up, with `lan0` forwarding port to `br0`. `br0` should only have an IPv6 link-local address, and `journalctl -u dhcpcd` shows the log lines above.

To see the generated dhcpcd config without booting, you can eval this flake and read the `dhcpcd.conf` file shown in the result.

flake.nix
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/6dadaf4375be35033e1c84395adbd53ff5fded96";
  outputs = { nixpkgs, ... }: {
    nixosConfigurations.repro = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [{
        system.stateVersion = "26.11";
        networking = {
          bridges.br0.interfaces = [ "lan0" ];
          interfaces = {
            lan0.useDHCP = false;
            br0.useDHCP = true;
          };
        };
      }];
    };
  };
}
```
`nix eval --raw .#nixosConfigurations.repro.config.systemd.services.dhcpcd.serviceConfig.ExecStart`

### Expected behaviour

`networking.interfaces.<name>.useDHCP = true` should make `dhcpcd` serve that interface, including bridges, whatever the value set for global `networking.useDHCP`.

Interfaces that the user did not declare keep their DHCP from the global default.

### Screenshots

_No response_

### Relevant log output
```console
<interface> ignoring due to interface type and no config
no valid interfaces found
```
### Additional context

Possible workarounds:
- Add all interfaces that should be served by `dhcpdcd` to a `networking.dhcpcd.allowInterfaces` list. The module will then write `allowinterfaces` to the generated `dhcpcd.conf` file.
  - Note that `allowinterfaces` is an allowlist, so interfaces not listed there will not be served.
- Set `networking.useDHCP` to false and, per interface, set `useDHCP` to true. This will also direct the module to add `allowinterfaces` to the configuration file, so interfaces without `useDHCP` set will be ignored.
- Add `"interface <interface>"` to `networking.dhcpcd.extraConfig`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1, NixOS, 26.11 (Zokor), 26.11.20261104.6dadaf4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/2hkrba0m7vmzsrrm48850n6zb0zwfvap-source`

### Notify maintainers

For `nixos/modules/tasks/network-interfaces.nix` (defines `networking.*` options): @rnhmjoj

`nixos/modules/services/networking/dhcpcd.nix` has no listed maintainer.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/595565
