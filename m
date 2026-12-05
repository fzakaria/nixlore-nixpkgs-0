From: "loynoir" <loynoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Request: nixos/security-ca-rollover
Date: Sat, 05 Dec 2026 08:37:48 +0000
Message-ID: <597847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597847
X-GitHub-Login: loynoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the proposed module

TL;DR: Propose an opt-in NixOS module that lets users choose, at boot time and at runtime, between a generation-pinned root CA snapshot for reproducibility and a rolling latest CA bundle for freshness, while keeping the rest of the system immutable. **Motivation: as AI accelerates mathematics and cryptanalysis, long-term cryptographic assumptions may not stay static, so NixOS needs a fast, controlled root CA rollover path.**

I appreciate that NixOS is consistently reproducible. I propose an opt-in module that gives users a choice at boot time and at runtime for the system root CA store: either use the certificate snapshot pinned to the current system generation, preserving reproducibility, or roll forward to the latest CA bundle, prioritizing freshness. The rest of the system remains immutable. The default preserves the current generation-pinned behavior; rolling mode is opt-in.

A possible option shape is:

security.pki.certificateMode = "generation" | "rolling";

In generation mode, the CA bundle comes from the current system generation. In rolling mode, NixOS obtains or refreshes the latest CA bundle through a systemd timer that periodically triggers fetch and verification, verifies the bundle against a signed manifest, and exposes it to the system trust store without changing the rest of the system. If verification fails, the system falls back to the generation-pinned bundle and logs the failure.

The rollover can be triggered at boot time, at runtime, or both. At boot time, a bootloader entry or an early-boot selector lets the user choose, for that boot only, whether to use the snapshot certificates or roll forward to the latest certificates. At runtime, the systemd timer or a manual trigger can fetch a newer bundle and then ask the user through a desktop notification, such as a Wayland notification or a D-Bus notification, whether to switch to the latest certificates. The notification offers switching to the latest certificates, keeping the current snapshot, or asking again later, with a configurable default action for non-interactive systems.

Proposed design decisions:

Rolling mode is driven by a systemd timer that periodically triggers fetch and verification, with an optional manual trigger that follows the same path. The boot-time choice is exposed as a bootloader entry or an early-boot selector. The runtime choice is exposed through a desktop notification over Wayland or D-Bus, with a configurable default action for non-interactive systems. The rolling certificate source is authenticated through a signed manifest, for example TUF or Sigstore, with update keys pinned in the NixOS configuration. The option is global by default, with per-boot and runtime overrides. Integration with security.pki adds a new submodule rather than changing existing defaults. Failures in rolling mode are non-fatal and fall back to the generation-pinned bundle.


### Additional context

The motivation is the trade-off between reproducibility and timely trust-store updates. If some CAs are compromised, waiting for a full rebuild and generation switch may be too slow. A rolling mode managed through a systemd timer, combined with boot-time and runtime prompts, can silently or interactively roll forward to updated certificates while keeping the rest of the system immutable.

I am also thinking about this in the context of AI's growing impact on mathematics and cryptography. Relevant examples include possible advances related to the Riemann hypothesis, integer factorization, discrete logarithms, elliptic-curve discrete logarithms, lattice problems, P versus NP, cryptanalytic attacks on hash functions, and post-quantum cryptographic schemes. I am not claiming a direct link between the Riemann hypothesis and CA security, nor am I claiming that AI has already solved or broken these problems. Rather, these examples illustrate why we should not assume that long-term cryptographic assumptions will remain static forever. If AI-driven mathematical or cryptanalytic progress eventually affects cryptography or the trust model around CAs, NixOS should have a fast, controlled mechanism for urgent root CA rollover.


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+module+%28new%29%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/597847
