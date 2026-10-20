From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: samba: enable mDNS by default
Date: Tue, 20 Oct 2026 12:03:40 +0000
Message-ID: <576372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576372
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Please enable mDNS by default, it's a basic feature every distro builds with since almost all file managers (and even Kodi) use mDNS to find samba servers. It's exhausting to use sambaFull just for mDNS since ceph keeps breaking and breaking, to the point it's nearly impossible to get into the time `nixos-rebuild` works after `nix flake update`.

### Steps to reproduce

1. Set up samba share without wsdd
2. Try to find it from other Linux machines

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/09063bd1f2b36fd9fd793c36dfade7bd40a93dfc";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.samba;
    };
}
```

`./result/bin/smbd -b | grep -i avahi`

### Expected behaviour

The command should return:
```
   HAVE_AVAHI_CLIENT_CLIENT_H
   HAVE_AVAHI_COMMON_WATCH_H
   HAVE_AVAHI_CLIENT_NEW
   HAVE_AVAHI_STRERROR
   HAVE_LIBAVAHI_CLIENT
   HAVE_LIBAVAHI_COMMON
   WITH_AVAHI_SUPPORT
````
Generally, I should be able to find the server from other Linux machines without wsdd

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

WS-Discovery support seem to be buggy in various Linux software, mDNS seem to work way better

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.111, NixOS, 26.11 (Zokor), 26.11.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/398fqjqkp383m7pyla9nxpi1is5vzywh-source`

### Notify maintainers

@aneeshusa @anthonyroussel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/576372
