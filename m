From: "8Vinso8" <8Vinso8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/throne: polkit rule in tunMode misses org.freedesktop.resolve1.flush-caches
Date: Fri, 20 Nov 2026 02:41:06 +0000
Message-ID: <590716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590716
X-GitHub-Login: 8Vinso8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When using `programs.throne.tunMode.enable = true` together with `services.resolved.enable = true`, an authentication prompt (Polkit) pops up asking for a password whenever Throne starts up or activates TUN mode:

> **Authentication Required**
> Authentication is required to flush DNS caches.
> `Action: org.freedesktop.resolve1.flush-caches`

### Steps to reproduce

1. Enable `programs.throne = { enable = true; tunMode.enable = true; };` and `services.resolved.enable = true;`.
2. Launch Throne and enable TUN mode.
3. Observe the org.freedesktop.resolve1.flush-caches Polkit prompt.

### Expected behaviour

No polkit prompt should appear for flushing dns cache.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

`"org.freedesktop.resolve1.flush-caches"` should be added to `allowedActionIds`:

https://github.com/NixOS/nixpkgs/blob/930bfa77d4825bcfc391f022fed6f462eb999482/nixos/modules/programs/throne.nix#L71-L79

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.4-zen2, NixOS, 26.11 (Zokor), 26.11.20261117.0490633`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/64d7bdawbnr6pwp2sgjm83jl6r95gimc-source`

### Notify maintainers

@tomasajt @aleksana @Mahdi-zarei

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
GitHub: https://github.com/NixOS/nixpkgs/issues/590716
