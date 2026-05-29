From: "sojsauz" <sojsauz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stevenblack-blocklist: entry "fe80::1%lo0 localhost" crashes dnsmasq, breaking DHCP on libvirt networks
Date: Fri, 29 May 2026 13:20:18 +0000
Message-ID: <525573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525573
X-GitHub-Login: sojsauz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Relying on libvirt's dnsmasq for DHCP on a system with `networking.stevenblack.enable = true` leaves guests unable to acquire IP addresses.

### Steps to reproduce

1. set `networking.stevenblack.enable = true`
2. start or restart libvirt network (e.g.  `sudo virsh net start default`)

### Expected behaviour

The entry should be omitted from the generated hosts file.

### Screenshots

_No response_

### Relevant log output

```console
May 29 14:04:52 fluorine dnsmasq[45815]: started, version 2.92rel2 cachesize 150
May 29 14:04:52 fluorine dnsmasq[45815]: compile time options: IPv6 GNU-getopt DBus no-UBus no-i18n IDN DHCP DHCPv6 no-Lua TFTP conntrack ipset nftset auth DNSSEC loop-detect inotify dumpfile
May 29 14:04:52 fluorine dnsmasq-dhcp[45815]: DHCP, IP range 192.168.122.2 -- 192.168.122.254, lease time 1h
May 29 14:04:52 fluorine dnsmasq-dhcp[45815]: DHCP, sockets bound exclusively to interface virbr0
May 29 14:04:52 fluorine dnsmasq[45815]: reading /etc/resolv.conf
May 29 14:04:52 fluorine dnsmasq[45815]: using nameserver 9.9.9.9#53
May 29 14:04:52 fluorine dnsmasq[45815]: using nameserver 2620:fe::fe#53
May 29 14:04:52 fluorine dnsmasq[45815]: using nameserver 1.1.1.1#53
May 29 14:04:52 fluorine dnsmasq[45815]: using nameserver 2606:4700:4700::1111#53
May 29 14:04:52 fluorine dnsmasq[45815]: bad address at /etc/hosts line 25
May 29 14:06:02 fluorine .libvirtd-wrapp[39758]: network port not found: Network port with UUID c3a6f5bd-dc7b-468d-8d13-ee349c4d4689 does not exist
```

### Additional context

Workaround:
```nix
environment.etc.hosts.source = lib.mkForce (
  pkgs.runCommand "sanitized-hosts" { } ''
    cat ${lib.concatStringsSep " " config.networking.hostFiles} | sed '/%lo0/d' > $out
  ''
);
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.20260523.64c08a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/81sr43harc753claf8bzyv3mrnjzq652-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/525573
