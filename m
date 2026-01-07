From: "iamtoaster" <iamtoaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clash-verge: TUN is blocked by nftables by default
Date: Wed, 07 Jan 2026 05:31:00 +0000
Message-ID: <477636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477636
X-GitHub-Login: iamtoaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When trying to use clash-verge with tun mode enabled:
```
  programs.clash-verge = {
    enable = true;
    serviceMode = true;
    tunMode = true;
    autoStart = true;
  };
```
System proxy mode works, and TUN device can be created. However, no traffic can pass through it. After some investigation, I discovered that the traffic is first being dropped by the reverse path filter, then by the input filter of nftable. I was able to fix those issues by adding the following to my configuration:
```
  networking.firewall = {
    trustedInterfaces = [ "Mihomo" ];
    extraReversePathFilterRules = ''iifname { "Mihomo" } accept comment "trusted interface"'';
  };
```
After which, the service works perfectly. I am unsure about security ramifications of this, but I can't see any problems myself.

### Steps to reproduce

1. Install the package like specified above;
2. Try to enable TUN mode and observe no network connectivity (proxy mode works fine);
3. Add nftables rules to allow the interface through rpfilter and input filters (the device may be called 'Meta' instead depending on clash configuration unrelated to nixos, should work fine either way if you replace the interface name accordingly);
4. Switch to new configuration;
5. Observe traffic being tunneled through the interface. 

### Expected behaviour

TUN works out of the box with tunMode=true

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Maybe an option similar to 'openFirewall' could be added?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-zen2, NixOS, 26.05 (Yarara), 26.05.20260102.fb7944c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source`

### Notify maintainers

@HHR2020 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/477636
