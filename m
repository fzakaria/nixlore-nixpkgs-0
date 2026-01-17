From: "fluiderson" <fluiderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.resolved: incorrectly generates the configuration file
Date: Sat, 17 Jan 2026 09:18:53 +0000
Message-ID: <480964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480964
X-GitHub-Login: fluiderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

In my system configuration, I have multiple nameservers (`networking.nameservers`). According to [resolved.conf(5)](https://freedesktop.org/software/systemd/man/259/resolved.conf.html), they should be transformed into a "space-separated list" in `/etc/systemd/resolved.conf`. Instead, they're transformed into multiple `DNS` options like this:

```
DNS=1.1.1.1
DNS=1.0.0.1
DNS=2606:4700:4700::1111
DNS=2606:4700:4700::1001
```

In addition to this, if `FallbackDNS` is set to `[ ]`, it's ignored instead of being transformed into `FallbackDNS=`. This can be worked around by setting it to `null`.

I suppose that all this is related to https://github.com/NixOS/nixpkgs/pull/416720, which changed the configuration format.

### Steps to reproduce

Apply options from the follwing snippet to the system configuration:

```
  networking = {
    nameservers = [
      "1.1.1.1"
      "1.0.0.1"
      "2606:4700:4700::1111"
      "2606:4700:4700::1001"
    ];
  };
  services.resolved = {
    enable = true;
    settings.Resolve = {
      FallbackDNS = [ ];
    };
  };
```

### Expected behaviour

See the "Describe the bug" & "Additional context" sections.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Current generated `/etc/systemd/resolved.conf`:

```
[Resolve]
DNS=1.1.1.1
DNS=1.0.0.1
DNS=2606:4700:4700::1111
DNS=2606:4700:4700::1001
DNSOverTLS=false
DNSSEC=false
LLMNR=true
```

Expected generated `/etc/systemd/resolved.conf`:

```
[Resolve]
DNS=1.1.1.1 1.0.0.1 2606:4700:4700::1111 2606:4700:4700::1001
DNSOverTLS=false
DNSSEC=false
FallbackDNS=
LLMNR=true
```

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.4-lqx1, NixOS, 26.05 (Yarara), 26.05pre928726.e4bae1bd10c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/9yzh0hf9mq844amfsypl08d8ywysksv1-nixos/nixos`
```

### Notify maintainers

@ElvishJerricco
@SuperSandro2000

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
GitHub: https://github.com/NixOS/nixpkgs/issues/480964
