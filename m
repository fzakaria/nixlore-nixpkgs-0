From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/lib/test-driver: D-Bus breaks after nixos-rebuild in nspawn tests
Date: Thu, 18 Jun 2026 16:26:28 +0000
Message-ID: <533016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533016
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

our NixOS tests are heavily [centered around systemd interaction](https://nixos.org/manual/nixos/stable/#ssec-all-machine-objects), to await (and assert) things like service health.
when running tests using the nspawn driver (#478109) tho, these tend to start failing once one interrupts the D-Bus, such as when using `nixos-rebuild switch` (relevant for testing deployments).


### Steps to reproduce

on https://github.com/KiaraGrouwstra/nixpkgs/commit/507a5c675721 run:

```
nix-build -A nixosTests.nspawn-daemon-reexec-dbus
```

### Expected behaviour

test passes (`switch-to-configuration` activation works on nspawn)

### Additional context

Disclaimer: I used a coding agent in the creation of this reproduction of the issue.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.0.10-zen1, NixOS, 26.11 (Zokor), 26.11pre-git`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.7`
- nixpkgs: `/nix/store/slrb6y4glmnzavmh5bfzh0fnxbvbm6wk-source`


### Notify maintainers

@kmein @tfc 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/533016
