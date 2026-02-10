From: "vonbirdie" <vonbirdie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pppd: pppd-$peer systemd service blocks network.target from starting until pppd connects to the peer or times out
Date: Tue, 10 Feb 2026 20:53:08 +0000
Message-ID: <489207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489207
X-GitHub-Login: vonbirdie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When configuring a PPPoE peer using pppd and it's unable to connect to the peer (no WAN cable connected for example or the ISP may be down), the systemd service that pppd generates prevents `network.target` from starting until pppd times out.

Many other services, [such as](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/networking/ntp/chrony.nix#L224) Chrony, uses `network.target` as a trigger to start themselves, which results in these services not starting until pppd times out (which on my set up appears to happen after ~300 seconds).

This appears to happen because pppd being [configured](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/networking/pppd.nix#L79) to start *before* `network.target` is allowed to start.

### Steps to reproduce

1. Configure a peer with pppd that is unable to connect
2. Boot the machine
3. network.target will not be started until pppd times out

### Expected behaviour

pppd struggling to connect should not prevent other network related services from starting

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The [description](https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/) of `network.target` appears to as as I interpret it suggest that configuring a service with `Before=network.target` is incorrect as the `network.target` being started doesn't mean much and is mainly meant to be used together with `After=network.target`, to allow other services to terminate and clean up before the network disappears.

I think an appropriate fix might be to remove `before = [ "network.target" ];` from the `pppd` systemd service [definition](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/networking/pppd.nix#L79C11-L79C41), but I'm not entirely sure how that would interact with firewalls starting (see the discussion about `network-pre.target` [here](https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/)). Another approach could be to additionally replace `after = [ "network-pre.target" ];` with `after = [ "network.target" ];` to allow firewalls to start before pppd tries to connect?

I'm seeing this behavior in a test that I run with `runNixOSTest` on my Arch Linux machine which I'm using to build a small router appliance. I'm just getting started with NixOS and can try to extract this test from my larger config if you think that would be helpful?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8-arch2-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/wcfq7vbca0qmxphmibwnivj917h8i0mh-nixpkgs/nixpkgs`

### Notify maintainers

@thoughtpolice 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/489207
