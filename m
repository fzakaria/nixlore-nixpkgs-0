From: "Crazzygamerr" <Crazzygamerr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pangolin: Badger plugin v1.2.0 unavailable
Date: Sat, 06 Jun 2026 22:20:18 +0000
Message-ID: <528964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528964
X-GitHub-Login: Crazzygamerr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The module configures Traefik to use the badger v1.2.0 plugin. The issue is that this plugin seems to be no longer available to download - https://plugins.traefik.io/public/download/github.com/fosrl/badger/v1.2.0

Source - https://github.com/NixOS/nixpkgs/blob/f3ce60d5372cbb1490033766bdd4748dc0128e86/nixos/modules/services/networking/pangolin.nix#L468

The version needs to be bumped up to something that's available >1.2.1. This can be verified by replacing the new version in the url and seeing the download. 

### Steps to reproduce

Enable pangolin service and configure basic options. Service and homepage comes up, but all routes will 404 due to Traefik fail.

### Expected behaviour

Successful download of the plugin and working proxy

### Screenshots

_No response_

### Relevant log output

```console
Jun 06 20:25:43 megha-surangam traefik[10357]: 2026-06-06T20:25:43Z ERR Plugins are disabled because an error has occurred. error="unable to set up plugins environment: unable to install plugin badger: unable to download plugin github.com/fosrl/badger: failed to call service: Get \"https://plugins.traefik.io/public/download/github.com/fosrl/badger/v1.2.0\": dial tcp: lookup plugins.traefik.io on 8.8.4.4:53: dial udp 8.8.4.4:53: connect: network is unreachable" plugins=["badger"]
Jun 06 20:25:54 megha-surangam traefik[10357]: 2026-06-06T20:25:54Z ERR error="invalid middleware \"badger@http\" configuration: invalid middleware type or middleware does not exist" entryPointName=websecure routerName=9-Jellyfin-router@http
```

### Additional context

Have tested successfully by manually overriding this option in my config to use v1.4.0 - https://codeberg.org/mystic-neutron/nixos-config/commit/79a2b4e9af38fd5d68336067ae337ef0c285f4f9

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.26, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`

### Notify maintainers

@jackrosenberg @water-sucks 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/528964
