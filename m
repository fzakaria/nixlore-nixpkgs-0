From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/bentopdf: nginx vhost options results in conflicts during eval
Date: Thu, 25 Jun 2026 22:09:06 +0000
Message-ID: <535407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535407
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I can neither use (only) `nginx.virtualHost` nor (only) `services.nginx.virtualHosts.<domain>` to define my VHost options.

I want to be able to use the following configuration:
```nix
        virtualHost = {
          forceSSL = true;
          useACMEHost = config.networking.domain;
          # Allow upload of PDF files up to 1G
          locations."/".extraConfig = ''
            client_max_body_size 1G;
          '';
        };
```
However if I use the module's `nginx.virtualHost` option, I get conflicting definitions of `locations."/".index` (`null` and non-`null`).

If I instead try to use `services.nginx.virtualHosts.<domain>`, I get a conflict on `useACMEHost` (`null` and non-`null`).

I _can_ make it work by setting `locations."/".extraConfig` through  `services.nginx.virtualHosts.<domain>`, and the other ones through `services.bentopdf.nginx.virtualHost`, but I don't think this is expected.

### Steps to reproduce

(Untested) modify the NixOS test to define the options I outlined, observe the evaluation error.

### Expected behaviour

I would expect to be able to write all my virtual host options in `services.bentopdf.nginx.virtualHost`.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.24, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `""`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

### Notify maintainers

---

**Note for maintainers:**  @charludo @stunkymonkey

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
GitHub: https://github.com/NixOS/nixpkgs/issues/535407
