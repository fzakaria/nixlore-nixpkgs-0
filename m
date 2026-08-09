From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord{,-{development,ptb,canary}: Failure to launch / module staging script does not account for $DISCORD_USER_DATA_DIR
Date: Sun, 09 Aug 2026 11:02:03 +0000
Message-ID: <550741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550741
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When launching any of the discord packages, there's now a custom script that stages the modules required by the discord client.
This script does not account for the `DISCORD_USER_DATA_DIR` environment variable, causing the app to fail to launch.

### Steps to reproduce

1. Set DISCORD_USER_DATA_DIR to a valid path
2. Observe crash

### Expected behaviour

Modules get staged into the correct directory ($DISCORD_USER_DATA_DIR/discord{suffix}/{version}/...).
App launches without fatal error.

### Screenshots

_No response_

### Relevant log output
```console
fatal: Error: Cannot find module 'discord_desktop_core'
Require stack:
- /nix/store/vnj8sqdlr3dnhkx54qdaja5vzpmg7ndx-discord-development-1.0.1001/opt/DiscordDevelopment/resources/app.asar/bundle.js
Error: Cannot find module 'discord_desktop_core'
Require stack:
- /nix/store/vnj8sqdlr3dnhkx54qdaja5vzpmg7ndx-discord-development-1.0.1001/opt/DiscordDevelopment/resources/app.asar/bundle.js
    at node:internal/modules/cjs/loader:1483:15
    at Module._resolveFilename (node:electron/js2c/browser_init:2:139374)
    at wrapResolveFilename (node:internal/modules/cjs/loader:1056:27)
    at defaultResolveImplForCJSLoading (node:internal/modules/cjs/loader:1080:10)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1101:12)
    at node:internal/modules/cjs/loader:1269:25
    at Module._load (node:electron/js2c/node_init:2:18095)
    at wrapModuleLoad (node:internal/modules/cjs/loader:262:19)
    at Module.require (node:internal/modules/cjs/loader:1583:12)
    at EventEmitter.<anonymous> (/nix/store/vnj8sqdlr3dnhkx54qdaja5vzpmg7ndx-discord-development-1.0.1001/opt/DiscordDevelopment/resources/app.asar/bundle.js:10:12997)
```
### Additional context

I rely on this client functionality to run multiple instances under different configurations, keeping localStorage separated to avoid conflicts.
Workaround for now is to manually copy the modules directory into the expected directory...

### System metadata

    ~  nix-shell -p nix-info --run "nix-info -m"                                                                           ✔  1.95   89%   7.86G 
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4, NixOS, 26.11 (Zokor), 26.11.20260719.241313f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev-pre20260722-dev_b931753
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, riscv32-linux, riscv64-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/Rory/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/Rory/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/Rory/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/Rory/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/aix8jdnqc5mb3ibg7p8lmsxsqmlz6iyr-lix-2.96.0-dev-pre20260722-dev_b931753/share`
 - nixpkgs: `/nix/store/7j1q60m17gf95k3s0gk2qvjqygnp1q36-source`

    ~                                                                                                          ✔  took 3s   1.95   89%   7.83G 

### Notify maintainers

@jopejoe1 @Scrumplex @Infinidoge @4evy @Artturin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/550741
