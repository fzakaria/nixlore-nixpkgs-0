From: "rotten777" <rotten777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: technitium-dns-server-library
Date: Wed, 21 Oct 2026 14:08:33 +0000
Message-ID: <576856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576856
X-GitHub-Login: rotten777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

There was a commit to update the version and it looks like a type in a URL causing 404 when trying to grab a tarball for the build

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350174271

### Relevant log output
```console
unpacking 1 channels...
building the system configuration...
these 8 derivations will be built:
  /nix/store/gb8lspqpyx4bgnw98xlp9vrgdh735c6f-source.drv
  /nix/store/6w1z9mrinb6xpkybjwwpxrsllqxacrkp-technitium-dns-server-library-15.6.2.drv
  /nix/store/qscj8mw1j2z9qf90qkr9ap72wq1lfc14-technitium-dns-server-15.6.2.drv
  /nix/store/fnl6acpw8qqibmw7jl33ls0als11inaf-unit-technitium-dns-server.service.drv
  /nix/store/b1ky59bqv7rfkndfhrylxkxhibx76zc8-system-units.drv
  /nix/store/b23lqsyadwk42d1m0f1ja1ps57682j0n-etc.drv
  /nix/store/45y0x837c8ikm8hy17izb7gcx8vdd5g2-activate.drv
  /nix/store/8fas3jaqdkmdsvkx734v5v782wp20hyg-nixos-system-b-26.05.12297.cd4ea8d57de1.drv
building '/nix/store/gb8lspqpyx4bgnw98xlp9vrgdh735c6f-source.drv'...
structuredAttrs is enabled

trying https://github.com/TechnitiumSoftware/TechnitiumLibrary/archive/refs/tags/dns-server-15.6.2.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
error: Cannot build '/nix/store/gb8lspqpyx4bgnw98xlp9vrgdh735c6f-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1lh4541xwpypbvjwsvk59w1qk47xqqa5-source
error: Cannot build '/nix/store/6w1z9mrinb6xpkybjwwpxrsllqxacrkp-technitium-dns-server-library-15.6.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6lbf2x6nhcv1kzc6j8kz35jkf3ygc8bl-technitium-dns-server-library-15.6.2
error: Cannot build '/nix/store/qscj8mw1j2z9qf90qkr9ap72wq1lfc14-technitium-dns-server-15.6.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dbi3r708hb5smankymkrwgz529hsg3k0-technitium-dns-server-15.6.2
error: Cannot build '/nix/store/fnl6acpw8qqibmw7jl33ls0als11inaf-unit-technitium-dns-server.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qxmzqvl98j13vagx995zda87agg2gg3j-unit-technitium-dns-server.service
error: Cannot build '/nix/store/b1ky59bqv7rfkndfhrylxkxhibx76zc8-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lxf8619agv1gg699lgl1f10q1q5jcfpf-system-units
error: Cannot build '/nix/store/b23lqsyadwk42d1m0f1ja1ps57682j0n-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yas199i440if6vd5v8b5x6kdslrs8dpx-etc
error: Cannot build '/nix/store/8fas3jaqdkmdsvkx734v5v782wp20hyg-nixos-system-b-26.05.12297.cd4ea8d57de1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mnhgm96xkr4p2yynjgk21r6dqpm05yw1-nixos-system-b-26.05.12297.cd4ea8d57de1
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 1.
```
### Additional context

I’m seeing a build failure that points to a 404 for technitium-dns-server-library. I’ve confirmed the URL is getting a 404 and I think I’ve found a working URL.

URL that may be right but I’m an idiot and new to troubleshooting this so keep that in mind
https://github.com/TechnitiumSoftware/TechnitiumLibrary/archive/refs/tags/dns-server-v15.6.2.tar.gz

URL current package.nix is attempting but getting a 404 on:
https://github.com/TechnitiumSoftware/TechnitiumLibrary/archive/refs/tags/dns-server-15.6.2.tar.gz

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.05 (Yarara), 26.05.12297.cd4ea8d57de1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/dbv56m0sg5yb26pakpwcqq7z33g0l831-nixos-26.05/nixos`

### Notify maintainers

@FabianRig
@AWildLeon

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576856
