From: "wangxiaoerYah" <wangxiaoerYah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networking: Type Error
Date: Tue, 21 Oct 2025 20:37:18 +0000
Message-ID: <454334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454334
X-GitHub-Login: wangxiaoerYah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug
```
Name
networking.wireguard.interfaces.<name>.fwMark
Description
Mark all wireguard packets originating from this interface with the given firewall mark. The firewall mark can be used in firewalls or policy routing to filter the wireguard packets. This can be useful for setup where all traffic goes through the wireguard tunnel, because the wireguard packets need to be routed differently.

Type
null or string
Default
null
Example
"0x6e6978"
```
When set as a String parameter according to the documentation, if `networking.wireguard.useNetworkd` is enabled, an error will be reported: `error: cannot compare a string with an integer`

I tracked the keyword in [wireguard-networkd.nix](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/services/networking/wireguard-networkd.nix#L55)

Perhaps the error is caused by `type = types.addCheck (types.attrsOf unitOption) check.netdev.sectionWireGuard;` in `systemd.network.netdevs.<name>.wireguardConfig`. Hopefully this can be fixed.
```
Name
systemd.network.netdevs.<name>.wireguardConfig
Description
Each attribute in this set specifies an option in the [WireGuard] section of the unit. See systemd.netdev(5) for details. Use PrivateKeyFile instead of PrivateKey: the nix store is world-readable.

Type
attribute set of (systemd option)
Default
{ }
Example
{
  FirewallMark = 42;
  ListenPort = 51820;
  PrivateKeyFile = "/etc/wireguard/secret.key";
}
```
FirewallMark in systemd.network.netdevs.<name>.wireguardConfig seems to be of type int.

### Steps to reproduce

noting

### Expected behaviour

error: cannot compare a string with an integer

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.17.2, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/a82n5cj45lrgn8grrshgfisbmfzk781s-source`

```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/454334
