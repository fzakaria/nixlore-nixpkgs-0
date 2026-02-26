From: "robcohen" <robcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nss-mdns: mDNS hostname resolution fails when loaded via nsncd
Date: Thu, 26 Feb 2026 17:45:00 +0000
Message-ID: <494438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494438
X-GitHub-Login: robcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When services.avahi.nssmdns4 = true is enabled, mDNS hostname resolution (e.g., getent hosts printer.local) fails even though:
  1. nss-mdns libraries are correctly loaded into nsncd (verified via /proc/<pid>/maps)
  2. nsncd successfully connects to the avahi socket (verified via strace)
  3. avahi-resolve -n hostname.local works instantly

  The nss-mdns module appears to return UNAVAIL instead of performing the actual lookup, causing glibc to fall through to subsequent NSS sources (like resolve/systemd-resolved), which then fail for .local domains.

### Steps to reproduce

1. Configure NixOS with avahi mDNS enabled:
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
  2. Rebuild and ensure a .local device exists on the network (e.g., a network printer)
  3. Verify avahi works directly:
  avahi-resolve -n HOSTNAME.local  # Works, returns IP
  4. Test via NSS/nsncd:
  getent hosts HOSTNAME.local  # Fails or times out
  5. Verify nss-mdns is loaded in nsncd:
  sudo cat /proc/$(pgrep nsncd)/maps | grep mdns
  # Shows libnss_mdns4.so.2 and libnss_mdns4_minimal.so.2 loaded
  6. Verify nsncd connects to avahi socket:
  sudo strace -f -p $(pgrep nsncd) -e connect 2>&1 | grep avahi &
  getent hosts HOSTNAME.local
  # Shows: connect(..., "/var/run/avahi-daemon/socket", ...) = 0

### Expected behaviour

getent hosts HOSTNAME.local should resolve to the correct IP address via nss-mdns/avahi, the same as avahi-resolve -n HOSTNAME.local.

### Screenshots

N/A

### Relevant log output
```console
# nss-mdns is loaded in nsncd:
  $ sudo cat /proc/$(pgrep nsncd)/maps | grep mdns
  7f844b668000-7f844b669000 r--p 00000000 103:02 15336839  /nix/store/nd79wwl6qblz9m9kcxf0izabfv5pv3qq-nss-mdns-0.15.1/lib/libnss_mdns4.so.2
  7f844b66e000-7f844b66f000 r--p 00000000 103:02 15336847  /nix/store/nd79wwl6qblz9m9kcxf0izabfv5pv3qq-nss-mdns-0.15.1/lib/libnss_mdns4_minimal.so.2

  # nsncd connects to avahi socket but resolution fails:
  $ sudo strace -f -p $(pgrep nsncd) -e connect 2>&1 | grep -v ENOENT &
  $ getent hosts DELLE6100B.local
  [pid 1237738] connect(6, {sa_family=AF_UNIX, sun_path="/var/run/avahi-daemon/socket"}, 110) = 0
  # No result returned, getent exits with code 2

  # Direct avahi resolution works:
  $ avahi-resolve -n DELLE6100B.local
  DELLE6100B.local	192.168.0.13

  $ time avahi-resolve -4 -n DELLE6100B.local
  DELLE6100B.local	192.168.0.13
  real	0m0.015s
```
### Additional context

_No response_

### System metadata

NixOS Infrastructure Development Environment

Commands:
  nix flake check          - Run all tests
  nix fmt                  - Format all nix files

System update scripts:
  check-versions           - Check for upstream releases
  update-system            - Update flake and rebuild NixOS
  update-home-manager      - Update Home Manager configuration
  full-update              - Run complete system update
  setup-claude-mcp         - Setup Claude Code MCP servers

Build ISOs/VMs:
  nix build .#slax-live-iso / .#brix-live-iso / .#emergency-iso
  nix build .#slax-vm / .#brix-vm

Dev shells: .#rust .#go .#python .#infrastructure .#kubernetes .#security
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13, NixOS, 25.11 (Xantusia), 25.11.20260224.e764fc9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/9hfp0agnm43kz72l5lpfn9var5p0x2fa-source`

### Notify maintainers

@flokli @picnoir (nsncd maintainers)
@mweinelt (avahi/nss-mdns maintainer)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/494438
