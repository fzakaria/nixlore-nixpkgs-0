From: "BastienClement" <BastienClement@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nixos/resolved:_dnsDelegates_fails_with_=E2=80=9Cattribute_'Res?= =?utf-8?q?olve'_missing=E2=80=9D?=
Date: Fri, 24 Jul 2026 06:25:08 +0000
Message-ID: <545142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545142
X-GitHub-Login: BastienClement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Configuring any `services.resolved.dnsDelegates` entry currently causes NixOS module evaluation to fail with:
```text
error: attribute 'Resolve' missing
```
The declared option schema requires delegate settings under:
```nix
services.resolved.dnsDelegates.<name>.Delegate
```
However, #535649 changed `transformSettings` to unconditionally access `settings.Resolve`. The DNS-delegate renderer passes a value shaped as `{ Delegate = { ... }; }` to that function, so valid `dnsDelegates` configurations can no longer be evaluated.

This is reproducible on current master at `588fe9a6f28d2ce8f1c99e4836248bcd9544a67f`. The offending change was also backported to `release-26.05` in #544736.

### Steps to reproduce

The existing Nixpkgs `systemd-resolved` test already contains a DNS-delegate configuration and reproduces the failure:
```console
nix eval --raw \
  'github:NixOS/nixpkgs/588fe9a6f28d2ce8f1c99e4836248bcd9544a67f#legacyPackages.x86_64-linux.nixosTests.systemd-resolved.drvPath'
```
Alternatively, configure a NixOS system with:
```nix
services.resolved = {
  enable = true;

  dnsDelegates.example.Delegate = {
    DNS = "100.100.100.100";
    Domains = [ "~example.test" ];
  };
};
```
Then evaluate or build the system configuration.

### Expected behaviour

The configuration should evaluate successfully and generate a file such as:
```ini
[Delegate]
DNS=100.100.100.100
Domains=~example.test
```
The existing `nixosTests.systemd-resolved` test should evaluate and pass.

### Screenshots

_No response_

### Relevant log output
```console
… while evaluating the option
  `nodes.client.environment.etc."systemd/dns-delegate.d/example-org.dns-delegate".text':

… while evaluating definitions from
  `nixos/modules/system/boot/resolved.nix':

error: attribute 'Resolve' missing
at nixos/modules/system/boot/resolved.nix:48:7:

    47|         value
    48|     ) settings.Resolve;
      |       ^
    49|   };
```
### Additional context

Relevant history:

- #480964 reported incorrect serialization of list-valued `resolved.conf` settings.
- #489824 added `services.resolved.dnsDelegates` and an end-to-end test. Its renderer intentionally calls `transformSettings` with a `{ Delegate = ...; }` value.
- #535649 corrected `transformSettings` for the main `{ Resolve = ...; }` configuration, but unintentionally made it incompatible with the DNS-delegate caller.
- #544736 backported the same change to `release-26.05`.

The existing `nixosTests.systemd-resolved` test includes a DNS-delegate scenario and currently fails during evaluation, so it should provide regression coverage for a fix.

### System metadata
```text
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35.2-microsoft-standard-WSL2, NixOS, 26.11 (Zokor), 26.11.20260719.241313f`
 - multi-user?: `yes`
 - sandbox?: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/7j1q60m17gf95k3s0gk2qvjqygnp1q36-source`
```
### Notify maintainers

@mweinelt @r-vdp @ElvishJerricco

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
GitHub: https://github.com/NixOS/nixpkgs/issues/545142
