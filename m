From: "june128" <june128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/acme: `acme-order-renew-<domain>.service` fails due to transitive dependency failing
Date: Tue, 29 Sep 2026 13:48:37 +0000
Message-ID: <568267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568267
X-GitHub-Login: june128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

A `acme-order-renew-<domain>.service` may fail due to a transitive dependency failing, resulting in no new certificate being issued. In my paticular case this resulted in no new certificate being issued, even tho a new domain was configured to be included in the certificate, but I imagine it could also result in renewals failing.

The dependency chain in question is `acme-order-renew-<domain>.service` depending on `acme-account-<id>.target` depending on `acme-order-renew-<another-domain>.service`, which is failing, resulting in the original `acme-order-renew-<domain>.service` failing with `acme-order-renew-<domain>.service: Job acme-order-renew-<domain>.service/start failed with result 'dependency'.`.

See also the attached screenshot for the concrete example, where `acme-order-renew-didays.de.service` doesn't work, because `acme-order-renew-staging.diday.org.service` is failing (due to an outdated ACME configuration in this case).

### Steps to reproduce

- Configure NixOS to retrieve certificates for multiple domains using ACME.
- Observe the `acme-account-<domain>.target` depending on one of those domains `acme-order-renew-<domain>` services.
- When this service, the `acme-account-<domain>.target` depends on, fails, then the entire `acme-order-renew-<domain>.service` for an unrelated domain also fails due to the transitive dependency.

### Expected behaviour

I would expect no transitive dependencies between different domains, so that one unlucky failed acme renewal wouldn't affect many other domains.

### Screenshots

https://github.com/user-attachments/assets/f4794f37-bd70-47d9-a1db-46b24faee382

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.05 (Yarara), 26.05.20260927.cf5e765`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/3a5jzlyfgc4imvkf2qibs5yb35nf0lz1-source`

### Notify maintainers

@arianvp @emilazy @m1cr0man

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
GitHub: https://github.com/NixOS/nixpkgs/issues/568267
