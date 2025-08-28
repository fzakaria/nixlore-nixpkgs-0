From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networking.firewall: trustedInterfaces not fully working with filterForward and checkReversePath
Date: Thu, 28 Aug 2025 14:05:23 +0000
Message-ID: <437920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437920
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I had to add:

``` nix
trustedInterfaces = [
    "virbr0"
];

extraForwardRules = ''
    iifname "virbr0" accept
    oifname "virbr0" ct state established,related accept
'';
```

to get my virtual machines working.

This is because I had:

``` nix
checkReversePath = "strict";
filterForward = true;
```

This is probably a minor oversight, this used to work just fine without manually adding the trusted interfaces or extraForwardRules.

The trusted interface must be added so that DNS and DHCP can work, and the extraForwardRules must be added to allow actual packets to go through.

### Steps to reproduce

1. run a virtual machine, I used libvirt with virt-manager with the "default" network via NAT and `e1000e`
2. ping or use the network
3. realize you don't have network and cry

### Expected behaviour

Network on a VM should just work without more config.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.3-lqx1, NixOS, 25.11 (Xantusia), 25.11.20250827.8a6d542`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source`

### Notify maintainers

I couldn't find the meta tag so I'm going to tag the top contributors to this file. If you know anyone better to tag, please do.

@edolstra 
@wkennington
@fpletz 
@nbdd0121 
@duament 
@mkg20001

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437920
