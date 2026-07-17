From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.ydata-profiling
Date: Fri, 17 Jul 2026 00:59:31 +0000
Message-ID: <542765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542765
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix-build -A python313Packages.ydata-profiling` on all platforms

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/337989152/nixlog/3/tail

### Relevant log output
```console
Checking runtime dependencies for ydata_profiling-4.18.1-py2.py3-none-any.whl
  - pandas!=1.4.0,<3.0,>1.5 not satisfied by version 3.0.4
  - visions<0.8.2,>=0.7.5 not satisfied by version 0.8.2
```
### Additional context

This package was also renamed and moved to https://github.com/Data-Centric-AI-Community/fg-data-profiling.

Just relaxing the dependencies doesn't work, because then there's Data-Centric-AI-Community/fg-data-profiling#1816. Once that's patched, I get "ImportError: cannot import name '_pocketfft' from 'scipy.fft'"

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33.2-microsoft-standard-WSL2, NixOS, 26.05 (Yarara), 26.05.20260710.8f0500b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/dkxbk4sjs8p64vybnaby5mj3nl1rr31g-source`

### Notify maintainers

@bcdarwin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/542765
