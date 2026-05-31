From: "Matt3o12" <Matt3o12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/adguardhome: adguardhome overrides http settings
Date: Sun, 31 May 2026 01:24:37 +0000
Message-ID: <526188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526188
X-GitHub-Login: Matt3o12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The adguard module seems to override all http settings. I noticed this when I upgraded my server to nixos 26.05 and adguard refused to start. After reading the [adguard config docs](https://github.com/AdguardTeam/AdGuardHome/wiki/Configuration#configuration-file), I noticed that `allow_unencrypted_doh` has been move to `http.doh.insecure_enabled`. 

Unfortunately, it seems like nixos always overrides all http settings. I suspect [this merge](https://github.com/NixOS/nixpkgs/blob/ec942ba042dad5ef097e2ef3a3effc034241f011/nixos/modules/services/networking/adguardhome.nix#L24) is the problem.

### Steps to reproduce

- set `services.adguardhome.settings.http.doh.insecure_enabled = lib.traceVal true`.
- rebuild  the system
- `/var/lib/AdGuardHome/AdGuardHome.yaml` reads:

```
http:
  address: 0.0.0.0:3000
log:
  verbose: false
[...]
```

### Expected behaviour

The settings should be:


```
http:
  address: 0.0.0.0:3000
  doh:
    insecure_enabled: true
log:
  verbose: false
[...]
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260528.ec942ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source`

### Notify maintainers

@numkem @iagocq @rhoriguchi @Golbinex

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
GitHub: https://github.com/NixOS/nixpkgs/issues/526188
