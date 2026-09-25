From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner: can't run actions that contain hashFiles() function
Date: Fri, 25 Sep 2026 16:58:24 +0000
Message-ID: <566909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566909
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

It looks like latest runner fails whenever `hashFiles()` function is used (there might be other built in ones too). Apparently it needs node20 to run it, which was removed from NixOS due to being depreciated.

Looks like github-runner has bundled node20 with it, but that was removed during build.

This the error I see:
```
Error: The template is not valid. /run/github-runner/nixos-runner1/[owner]/[repo]/./.github/actions/devenv/action.yml (Line: 40, Col: 14): An error occurred trying to start process '/nix/store/dbayshmzyzmb2fp74fgpdbv5056dbdhb-github-runner-2.337.0/lib/externals/node20/bin/node' with working directory '/run/github-runner/nixos-runner1/[owner]/[repo]'. No such file or directory
```
There's more details here: https://github.com/actions/runner/issues/4737

I tried to follow the (looks like copilot generated) advice given adding node20 back to get things working at least temporarily, but it of course doesn't work.
```
Failed tests:
out/Release/node --no-warnings /build/node-v20.20.2/test/parallel/test-crypto-authenticated.js
make: *** [Makefile:556: test-ci-js] Error 1
error: Cannot build '/nix/store/09g7iypz4ys9hax4d1ajnxh8rp1wnirj-nodejs-slim-20.20.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/0757l0sqivkk243pvr3ksh03m7h2kpja-nodejs-slim-20.20.2-npm
         /nix/store/7bfiafhi3pjf8d9f025hwvxigdhd1sp4-nodejs-slim-20.20.2-corepack
         /nix/store/hl1f7zcfjwy1xx70h6mnixjpwpsk7ii3-nodejs-slim-20.20.2-libv8
         /nix/store/wfymc28j0y02pca309907pyvf32p4w25-nodejs-slim-20.20.2-dev
         /nix/store/xblig6yxyralmvdncxi8cp86c63j4z4k-nodejs-slim-20.20.2
error: Cannot build '/nix/store/n2wgwnis7kb402jzv20a6k3xkwd75s9m-nodejs-20.20.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/iva0ni1kz2g8yg8sam7ggqd0adqzi6ln-nodejs-20.20.2
error: Cannot build '/nix/store/3hlwgx8lnk7f924xxm4yvh8cgj9mp29z-github-runner-2.337.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vjvx1cvi19n73bzkg27j1h9nij13i7bw-github-runner-2.337.0
error: Cannot build '/nix/store/qjyxhgdf8113kjfasss4kkhqs9f9pbbq-unit-github-runner-nixos-runner1.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h1hgvhd7gkdqzcpp44rlbdgfn0vrs4d2-unit-github-runner-nixos-runner1.service
error: Cannot build '/nix/store/nbm0s25743s7nnb8x90amkw8s2w9yg02-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/scjs90snsr4k91n25z43fwpw050gwy3x-system-units
error: Cannot build '/nix/store/c1csgxzyzs45l4srjgyfdh8ss18wnai9-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pqz3kyj5nqqaazsi53869k04nd5ydwk8-etc
error: Cannot build '/nix/store/imqz1p5fd4n3yv3yd6q5zg5g64nwxcqw-nixos-system-unnamed-26.05.10529.c508844df6c2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8j3h28yxp9x5fhhq777n7k0w3pdzsrlg-nixos-system-unnamed-26.05.10529.c508844df6c2
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
```
Is there a quick workaround that could be applied?

I tried to use older version of nixpkgs but one from around end of July the github rejects and refuses to work saying it is too old.

### Steps to reproduce

Start a workflow that contains `hashFiles()`

### Expected behaviour

Have the workflow execute without errors.

### Screenshots

_No response_

### Relevant log output
```console
Error: The template is not valid. /run/github-runner/nixos-runner1/[owner]/[repo]/./.github/actions/devenv/action.yml (Line: 40, Col: 14): An error occurred trying to start process '/nix/store/dbayshmzyzmb2fp74fgpdbv5056dbdhb-github-runner-2.337.0/lib/externals/node20/bin/node' with working directory '/run/github-runner/nixos-runner1/[owner]/[repo]'. No such file or directory
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.39, NixOS, 26.05 (Yarara), 26.05.10529.c508844df6c2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/z2x0pki1q574vw0p3mx0nfvsychpnm0g-nixos-26.05/nixos`

### Notify maintainers

@veehaitch @kfollesdal @aanderse @zimbatm @osnyx

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566909
