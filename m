From: "ssalggnikool" <ssalggnikool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord: fails to launch when `withOpenASAR = true;` on aarch64-darwin
Date: Tue, 20 Oct 2026 04:39:21 +0000
Message-ID: <576232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576232
X-GitHub-Login: ssalggnikool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

discord fails to launch on darwin if you're using `withOpenASAR = true;`

### Steps to reproduce

1. include this in your config
    ```nix
    environment.systemPackages = with pkgs; [
    	(discord.override { withOpenASAR = true; })
    ];
    ```
2. open discord, observe how it closes after a second, an error will show if opened from terminal

### Expected behaviour

discord to launch successfully

### Screenshots

_No response_

### Relevant log output

```console
Error: Cannot find module 'discord_desktop_core'
Require stack:
- /Applications/Nix Apps/Discord.app/Contents/Resources/app.asar/bootstrap.js
- /Applications/Nix Apps/Discord.app/Contents/Resources/app.asar/index.js
-
    at node:internal/modules/cjs/loader:1524:15
    at Module._resolveFilename (node:electron/js2c/browser_init:2:144728)
    at wrapResolveFilename (node:internal/modules/cjs/loader:1078:27)
    at defaultResolveImplForCJSLoading (node:internal/modules/cjs/loader:1102:10)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1129:12)
    at node:internal/modules/cjs/loader:1301:5
    at Module._load (node:electron/js2c/node_init:2:18159)
    at wrapModuleLoad (node:internal/modules/cjs/loader:262:19)
    at Module.require (node:internal/modules/cjs/loader:1624:12)
    at require (node:internal/modules/helpers:153:16) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/Applications/Nix Apps/Discord.app/Contents/Resources/app.asar/bootstrap.js',
    '/Applications/Nix Apps/Discord.app/Contents/Resources/app.asar/index.js',
    undefined
  ]
} uncaughtException
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.9`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/fjr02205wq70r3vghhfbfzv5g97nr4ya-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@Artturin @4evy @Infinidoge @jopejoe1 @Scrumplex

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576232
