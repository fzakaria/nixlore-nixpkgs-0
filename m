From: "snoweuph" <snoweuph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: d2: Missing Dependencys are not Packaged
Date: Sun, 09 Nov 2025 03:29:53 +0000
Message-ID: <459954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459954
X-GitHub-Login: snoweuph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I just installed d2 in a nix develop shell and a normal nix shell and can't generate pngs

### Steps to reproduce

1. install package
2. create most simplistic d2 file: `a-->b`
3. run `d2 in.d2 out.png`
4. get big error about missing deps

### Expected behaviour

the nix package should ship all dependencies

### Screenshots

_No response_

### Relevant log output
```console
 nix-shell -p d2
this path will be fetched (15.24 MiB download, 59.48 MiB unpacked):
  /nix/store/mmmdclb2d5vvplq1zyxmgy1lnnan5hc5-d2-0.7.1
copying path '/nix/store/mmmdclb2d5vvplq1zyxmgy1lnnan5hc5-d2-0.7.1' from 'https://cache.nixos.org'...

[nix-shell:~/Downloads]$ which d2
/nix/store/mmmdclb2d5vvplq1zyxmgy1lnnan5hc5-d2-0.7.1/bin/d2

[nix-shell:~/Downloads]$ d2 test.d2 test.png
BEWARE: your OS is not officially supported by Playwright; downloading fallback build for ubuntu20.04-x64.
BEWARE: your OS is not officially supported by Playwright; downloading fallback build for ubuntu20.04-x64.
Playwright Host validation warning: 
╔══════════════════════════════════════════════════════╗
║ Host system is missing dependencies to run browsers. ║
║ Missing libraries:                                   ║
║     libglib-2.0.so.0                                 ║
║     libgobject-2.0.so.0                              ║
║     libnss3.so                                       ║
║     libnssutil3.so                                   ║
║     libsmime3.so                                     ║
║     libnspr4.so                                      ║
║     libdbus-1.so.3                                   ║
║     libatk-1.0.so.0                                  ║
║     libatk-bridge-2.0.so.0                           ║
║     libcups.so.2                                     ║
║     libgio-2.0.so.0                                  ║
║     libdrm.so.2                                      ║
║     libexpat.so.1                                    ║
║     libxcb.so.1                                      ║
║     libxkbcommon.so.0                                ║
║     libatspi.so.0                                    ║
║     libX11.so.6                                      ║
║     libXcomposite.so.1                               ║
║     libXdamage.so.1                                  ║
║     libXext.so.6                                     ║
║     libXfixes.so.3                                   ║
║     libXrandr.so.2                                   ║
║     libgbm.so.1                                      ║
║     libpango-1.0.so.0                                ║
║     libcairo.so.2                                    ║
║     libudev.so.1                                     ║
║     libasound.so.2                                   ║
╚══════════════════════════════════════════════════════╝
    at validateDependenciesLinux (/home/snoweuph/.cache/ms-playwright-go/1.47.2/package/lib/server/registry/dependencies.js:216:9)
    at async Registry._validateHostRequirements (/home/snoweuph/.cache/ms-playwright-go/1.47.2/package/lib/server/registry/index.js:626:43)
    at async Registry._validateHostRequirementsForExecutableIfNeeded (/home/snoweuph/.cache/ms-playwright-go/1.47.2/package/lib/server/registry/index.js:724:7)
    at async Registry.validateHostRequirementsForExecutablesIfNeeded (/home/snoweuph/.cache/ms-playwright-go/1.47.2/package/lib/server/registry/index.js:713:43)
    at async t.<anonymous> (/home/snoweuph/.cache/ms-playwright-go/1.47.2/package/lib/cli/program.js:119:7)
err: failed to launch Chromium: playwright: 
err: ╔══════════════════════════════════════════════════════╗
err: ║ Host system is missing dependencies to run browsers. ║
err: ║ Missing libraries:                                   ║
err: ║     libglib-2.0.so.0                                 ║
err: ║     libgobject-2.0.so.0                              ║
err: ║     libnss3.so                                       ║
err: ║     libnssutil3.so                                   ║
err: ║     libsmime3.so                                     ║
err: ║     libnspr4.so                                      ║
err: ║     libdbus-1.so.3                                   ║
err: ║     libatk-1.0.so.0                                  ║
err: ║     libatk-bridge-2.0.so.0                           ║
err: ║     libcups.so.2                                     ║
err: ║     libgio-2.0.so.0                                  ║
err: ║     libdrm.so.2                                      ║
err: ║     libexpat.so.1                                    ║
err: ║     libxcb.so.1                                      ║
err: ║     libxkbcommon.so.0                                ║
err: ║     libatspi.so.0                                    ║
err: ║     libX11.so.6                                      ║
err: ║     libXcomposite.so.1                               ║
err: ║     libXdamage.so.1                                  ║
err: ║     libXext.so.6                                     ║
err: ║     libXfixes.so.3                                   ║
err: ║     libXrandr.so.2                                   ║
err: ║     libgbm.so.1                                      ║
err: ║     libpango-1.0.so.0                                ║
err: ║     libcairo.so.2                                    ║
err: ║     libudev.so.1                                     ║
err: ║     libasound.so.2                                   ║
err: ╚══════════════════════════════════════════════════════╝
```
### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251102.b3d51a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/1wnxdqr2n1pj80lirh9pzsymslx8zd9l-source`

### Notify maintainers

@dit7ya
@kashw2

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459954
