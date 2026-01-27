From: "Kisel13" <Kisel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tailscale: network doesn't work when connected to tailnet
Date: Tue, 27 Jan 2026 19:23:23 +0000
Message-ID: <484480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484480
X-GitHub-Login: Kisel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When connected to tailtent, I can't use network at all. Can't ping any ip address (public, or tailnet local), or any domen name.

### Steps to reproduce

1. Set `services.tailscale.enable = true`
2. Run `tailscale up`
3. Try ping anything

### Expected behaviour

Connection to tailnet with functioning network

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

`tailscale0` exists:
```
4: tailscale0: <POINTOPOINT,MULTICAST,NOARP,UP,LOWER_UP> mtu 1280 qdisc fq_codel state UNKNOWN group default qlen 500
    link/none
    inet 100.85.168.93/32 scope global tailscale0
       valid_lft forever preferred_lft forever
    inet6 fd7a:115c:a1e0::4b01:a887/128 scope global
       valid_lft forever preferred_lft forever
    inet6 fe80::2f91:7b44:c1b7:35d9/64 scope link stable-privacy proto kernel_ll
       valid_lft forever preferred_lft forever
```
but not in routes when tailscale is up:
```
default via 192.168.0.1 dev wlp0s29u1u5 proto dhcp src 192.168.0.16 metric 600
172.17.0.0/16 dev docker0 proto kernel scope link src 172.17.0.1 linkdown
172.18.0.0/16 dev br-38ae7eb4f72b proto kernel scope link src 172.18.0.1 linkdown
172.19.0.0/16 dev br-0d925a30f92b proto kernel scope link src 172.19.0.1 linkdown
172.20.0.0/16 dev br-de495976b043 proto kernel scope link src 172.20.0.1 linkdown
172.21.0.0/16 dev br-fda1635e12a6 proto kernel scope link src 172.21.0.1 linkdown
172.23.0.0/16 dev br-13be3dfa61c7 proto kernel scope link src 172.23.0.1 linkdown
172.24.0.0/16 dev br-2c3f879cdd43 proto kernel scope link src 172.24.0.1 linkdown
172.25.0.0/16 dev br-9e7fa78d17c8 proto kernel scope link src 172.25.0.1 linkdown
192.168.0.0/24 dev wlp0s29u1u5 proto kernel scope link src 192.168.0.16 metric 600
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7, NixOS, 26.05 (Yarara), 26.05.20260125.359de67`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/i0sijfdp6his3yi2cxhfjhxw3x53jxqb-source`

### Notify maintainers

@martinbaillie @06kellyjac @mfrw @philiptaron @pyrox0 @ryan4yin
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
GitHub: https://github.com/NixOS/nixpkgs/issues/484480
