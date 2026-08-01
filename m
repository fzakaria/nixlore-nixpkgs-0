From: "jungfred" <jungfred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: folo: fails to launch on x86_64
Date: Sat, 01 Aug 2026 11:24:51 +0000
Message-ID: <548046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548046
X-GitHub-Login: jungfred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I've installed the package 'folo' in version 1.11.0 as user with `users.users.USERNAME.packages = with pkgs; [ folo ];`.
When trying to launch it throws this error:

```
[thomas@nixos:~]$ follow
App threw an error during load
Error [ERR_MODULE_NOT_FOUND]: Cannot find package 'jsdom' imported from /nix/store/n64vy8w8f0f8jkafdlc36yslwr387yxa-folo-1.11.0/share/follow/apps/desktop/dist/main/index.js
    at Object.getPackageJSONURL (node:internal/modules/package_json_reader:301:9)
    at packageResolve (node:internal/modules/esm/resolve:780:81)
    at moduleResolve (node:internal/modules/esm/resolve:871:18)
    at defaultResolve (node:internal/modules/esm/resolve:1004:11)
    at #cachedDefaultResolve (node:internal/modules/esm/loader:691:20)
    at #resolveAndMaybeBlockOnLoaderThread (node:internal/modules/esm/loader:708:38)
    at ModuleLoader.resolveSync (node:internal/modules/esm/loader:740:52)
    at #resolve (node:internal/modules/esm/loader:673:17)
    at ModuleLoader.getOrCreateModuleJob (node:internal/modules/esm/loader:593:35)
    at ModuleJob.syncLink (node:internal/modules/esm/module_job:163:33)
A JavaScript error occurred in the main process
Uncaught Exception:
Error [ERR_MODULE_NOT_FOUND]: Cannot find package 'jsdom' imported from /nix/store/n64vy8w8f0f8jkafdlc36yslwr387yxa-folo-1.11.0/share/follow/apps/desktop/dist/main/index.js
    at Object.getPackageJSONURL (node:internal/modules/package_json_reader:301:9)
    at packageResolve (node:internal/modules/esm/resolve:780:81)
    at moduleResolve (node:internal/modules/esm/resolve:871:18)
    at defaultResolve (node:internal/modules/esm/resolve:1004:11)
    at #cachedDefaultResolve (node:internal/modules/esm/loader:691:20)
    at #resolveAndMaybeBlockOnLoaderThread (node:internal/modules/esm/loader:708:38)
    at ModuleLoader.resolveSync (node:internal/modules/esm/loader:740:52)
    at #resolve (node:internal/modules/esm/loader:673:17)
    at ModuleLoader.getOrCreateModuleJob (node:internal/modules/esm/loader:593:35)
    at ModuleJob.syncLink (node:internal/modules/esm/module_job:163:33)
```


The same error appeared before, when i had installed it temporarily with `nix-shell -p folo`
If i launch the application from desktop icon, no window/gui appears.


### Steps to reproduce

1. Install folo under user with `users.users.USERNAME.packages = with pkgs; [ folo ];` or temporarily with `nix-shell -p folo`.
2. Launch application from terminal with `follow`
3. Application fails to launch with error.

### Expected behaviour

Launch the application with no error.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Operating System: NixOS 26.11
KDE Plasma Version: 6.7.3
KDE Frameworks Version: 6.28.0
Qt Version: 6.11.1
Kernel Version: 7.1.5 (64-bit)
Graphics Platform: Wayland
Processors: 16 × AMD Ryzen 7 5700X3D 8-Core Processor
Memory: 32 GiB of RAM (31.3 GiB usable)
Graphics Processor: AMD Radeon RX 7800 XT

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.11 (Zokor), 26.11pre1042126.624af665418d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/46bprdyqaq9dhp714w0afjz9p2j3ggaw-nixos/nixos`

### Notify maintainers

@amadejkastelic 
@iosmanthus 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/548046
