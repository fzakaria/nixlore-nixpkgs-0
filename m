From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/facter: auto-configured per-interface DHCP overrides the default Wi-Fi route metric
Date: Sat, 28 Feb 2026 18:14:39 +0000
Message-ID: <495271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495271
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Facter automatically configures each interface in `networking.interfaces` when it detects network interfaces and `hardware.facter.detected.dhcp.enable` isn't explicitly set to false:

https://github.com/NixOS/nixpkgs/blob/7622386d4aa5b3c86708e1917e1d0598ae212646/nixos/modules/hardware/facter/networking/default.nix#L69

These options end up overriding the defaults configured in the systemd network module:

https://github.com/NixOS/nixpkgs/blob/7622386d4aa5b3c86708e1917e1d0598ae212646/nixos/modules/tasks/network-interfaces-systemd.nix#L60-L79

Importantly:

1. This prevents`IPv6PrivacyExtensions` from being set.
2. This prevents the route metric for wireless interfaces from being set to 1025, so they end up with the same priority as wired interfaces.

The direct fix would be to set these options (`IPv6PrivacyExtensions` and the `RouteMetric`) on each interface in addition to the `useDHCP` option.

---

However, looking at `hardware.facter.detected.dhcp` more closely, I think it would simply be better to remove it entirely (unless it's doing something I'm not seeing):

1. By default (without facter), NixOS will already do the right thing. DHCP will be enabled on all interfaces without explicit IP addresses, unless the user explicitly turns it off by setting `networking.useDHCP = false`.
2. The facter module then sets `useDHCP` on each interface individually, which is redundant (and arguably harmful) given the default behavior (1).
3. The facter module also sets [`networking.useDHCP`](https://github.com/NixOS/nixpkgs/blob/7622386d4aa5b3c86708e1917e1d0598ae212646/nixos/modules/tasks/network-interfaces.nix#L1637-L1645), which is already the default.

### Steps to reproduce

1. Configure facter (generate a report and set `hardware.facter.reportPath`).
2. Enable `networking.useNetworkd`.
3. Notice that the `RouteMetric` for wireless interfaces is 1024, the same as for wired (Ethernet) interfaces, instead of 1025.

### Expected behaviour

Wireless interfaces should have a higher route metric (lower priority) than wired interfaces.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9-zen1, NixOS, 26.05 (Yarara), 26.05.20260226.0ae919e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/a1p9l0jkl3w491zjqhrzpqrcn8frm610-source`


### Notify maintainers

@Mic92 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495271
