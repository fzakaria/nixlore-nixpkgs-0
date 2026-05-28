From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/resolved: incomplete option mapping and removed "extraConfig"
Date: Thu, 28 May 2026 23:33:47 +0000
Message-ID: <525388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525388
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.05)

### Describe the bug

https://github.com/NixOS/nixpkgs/commit/ab385083dca84eedba7e44dc570809cb6a05754c removed the "extraConfig" option and mapped a hand full of the options into "native" nix options.

However this mapping is incomplete and is missing a bunch of options that formerly were supported through the extraConfig option.

Like e.g.:
* MulticastDNS
* Cache
* DNSStubListener
* ReadEtcHosts

See official documentation for full list of options: https://www.freedesktop.org/software/systemd/man/251/resolved.conf.html

### Steps to reproduce

Try to update a 25.11 system to 26.05 containing the following config:
```
  services.resolved = {
    enable = true;
    llmnr = "false";
    dnssec = "false";
    dnsovertls = "opportunistic";
    extraConfig = "MulticastDNS=true\nCache=true\nDNSStubListener=true\nReadEtcHosts=true";
  };
```

### Expected behaviour

Either extraConfig still existing or all options to be mapped into `services.resolved.settings.Resolve.*`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

these 2 paths will be fetched (0.07 MiB download, 0.27 MiB unpacked):
  /nix/store/jci7gw90lh2vdjaxkb6pzf9xp4v08wzs-stdenv-linux
  /nix/store/csra6zhdjw7rjzv98fycz7qjalyv55k2-xz-5.8.3-bin
copying path '/nix/store/csra6zhdjw7rjzv98fycz7qjalyv55k2-xz-5.8.3-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/jci7gw90lh2vdjaxkb6pzf9xp4v08wzs-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.9, NixOS, 25.11 (Xantusia), 25.11.11278.b77b3de87756`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-26.05, nixos-25.05-25.05, nixos-25.11-25.11, nixos-26.05-26.05, nixos-unstable"`
 - nixpkgs: `/nix/store/xp5vxfv5q51y32kvm8fy7vcn9g6pjvrc-nixos-26.05/nixos`

### Notify maintainers

/cc @delliottxyz @SuperSandro2000 as this is your commit
/cc systemd package maintainer @flokli @nikstur @ElvishJerricco @LordGrimmauld @aanderse @arianvp @balsoft @infinisil @pyrox0 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/525388
