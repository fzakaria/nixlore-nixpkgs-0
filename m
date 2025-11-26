From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord-canary: fails to launch with OpenASAR
Date: Wed, 26 Nov 2025 11:14:42 +0000
Message-ID: <465226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465226
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

Similar to an old issue #269956, `discord-canary` crashes on startup if the `withOpenASAR` override is enabled. 

### Steps to reproduce

Override the `discord-canary` package as such:
```Nix
(discord-canary.override {
     withOpenASAR = true;
      withVencord = true;
    })
```

### Expected behaviour

The client starts up as expected.

### Screenshots

_No response_

### Relevant log output

```console
kibter@necoarc:~/ > discordcanary
[Nix] Disabling updates already done
[Vencord] Starting up...
[Vencord] Loading original Discord app.asar
[OpenAsar > Init] OpenAsar 0-unstable-2025-09-17
[OpenAsar > Settings] /home/kibter/.config/discordcanary/settings.json {
  SKIP_HOST_UPDATE: true,
  DANGEROUS_ENABLE_DEVTOOLS_ONLY_ENABLE_IF_YOU_KNOW_WHAT_YOURE_DOING: true,
  BACKGROUND_COLOR: '#000000',
  openasar: { setup: true, quickstart: true },
  offloadAdmControls: true,
  enableHardwareAcceleration: true,
  chromiumSwitches: {},
  IS_MAXIMIZED: true,
  IS_MINIMIZED: false,
  WINDOW_BOUNDS: { x: 1024, y: 32, width: 1024, height: 1248 },
  trayBalloonShown: true
}
[OpenAsar > BuildInfo] { releaseChannel: 'canary', version: '0.0.811' }
[OpenAsar > Modules] Checking
[OpenAsar > Modules] Update: discord_desktop_core 0 -> 3
[OpenAsar > Modules] Update: discord_utils 0 -> 9
[OpenAsar > Modules] Update: discord_voice 0 -> 4
Error: Cannot find module 'discord_desktop_core'
Require stack:
- /nix/store/x0nqrywhp80m27nlr7imrhhvja51spmk-discord-canary-0.0.811/opt/DiscordCanary/resources/_app.asar/bootstrap.js
- /nix/store/x0nqrywhp80m27nlr7imrhhvja51spmk-discord-canary-0.0.811/opt/DiscordCanary/resources/_app.asar/index.js
- /nix/store/m04ii807qcqb0rcjrwwljdnrwpiikbgy-vencord-1.13.6/patcher.js
- /nix/store/x0nqrywhp80m27nlr7imrhhvja51spmk-discord-canary-0.0.811/opt/DiscordCanary/resources/_app.asar/index.js
- 
    at Module._resolveFilename (node:internal/modules/cjs/loader:1390:15)
    at s._resolveFilename (node:electron/js2c/browser_init:2:130951)
    at defaultResolveImpl (node:internal/modules/cjs/loader:1032:19)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1037:22)
    at Module._load (node:internal/modules/cjs/loader:1199:37)
    at c._load (node:electron/js2c/node_init:2:17993)
    at TracingChannel.traceSync (node:diagnostics_channel:322:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:244:24)
    at Module.require (node:internal/modules/cjs/loader:1470:12)
    at require (node:internal/modules/helpers:147:16) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/x0nqrywhp80m27nlr7imrhhvja51spmk-discord-canary-0.0.811/opt/DiscordCanary/resources/_app.asar/bootstrap.js',
    '/nix/store/x0nqrywhp80m27nlr7imrhhvja51spmk-discord-canary-0.0.811/opt/DiscordCanary/resources/_app.asar/index.js',
    '/nix/store/m04ii807qcqb0rcjrwwljdnrwpiikbgy-vencord-1.13.6/patcher.js',
    '/nix/store/x0nqrywhp80m27nlr7imrhhvja51spmk-discord-canary-0.0.811/opt/DiscordCanary/resources/_app.asar/index.js',
    undefined
  ]
} uncaughtException
```

### Additional context

The crash does not happen if the openASAR override is commented out.
```Nix
(discord-canary.override {
     # withOpenASAR = true;
      withVencord = true;
    })
```
I haven't tested the other versions, hence I cannot comment on whether this issue persists for other clients.

### System metadata

```Nix
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11pre901419.5ae3b07d8d65`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
 - nixpkgs: `/nix/store/8r122bbj0jfjv469zbzwjvkxk72l839v-source`
```

### Notify maintainers


@Artturin @FlameFlag @Infinidoge @jopejoe1 @Scrumplex 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/465226
