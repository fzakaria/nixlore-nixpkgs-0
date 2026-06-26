From: "ARitz-Cracker" <ARitz-Cracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord: does not launch on amd64-linux
Date: Fri, 26 Jun 2026 14:57:00 +0000
Message-ID: <535698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535698
X-GitHub-Login: ARitz-Cracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I click discord in my app menu or run `discord` in my terminal, the initial loading spinner shows for a split-second, then vanishes.

### Steps to reproduce

1. launch discord
2. get mildly disappointed (optional)

### Expected behaviour

I should be able to see the list of guilds that I'll probably never open for a few months

### Screenshots

https://github.com/user-attachments/assets/273d3f30-da1a-493c-a463-fd0bd2512349

### Relevant log output
```console
[Nix] Disabling updates already done
Discord 1.0.138
Gtk-Message: 10:50:31.242: Failed to load module "appmenu-gtk-module": 'gtk_module_display_init': /run/current-system/sw/lib/gtk-3.0/modules/libcolorreload-gtk-module.so: undefined symbol: gtk_module_display_init
App ready
(node:28686) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
(Use `discord --trace-deprecation ...` to show where the warning was created)
Starting app.
Starting updater.
6/26/2026, 10:50:31 AM EDT [Modules] Modules initializing
6/26/2026, 10:50:31 AM EDT [Modules] Distribution: remote
6/26/2026, 10:50:31 AM EDT [Modules] Host updates: disabled
6/26/2026, 10:50:31 AM EDT [Modules] Module updates: enabled
6/26/2026, 10:50:31 AM EDT [Modules] Module install path: /home/aritz/.config/discord/1.0.138/modules
6/26/2026, 10:50:31 AM EDT [Modules] Module installed file path: /home/aritz/.config/discord/1.0.138/modules/installed.json
6/26/2026, 10:50:31 AM EDT [Modules] Module download path: /home/aritz/.config/discord/1.0.138/modules/pending
splashScreen.initSplash(false)
blackbox: 6/26/2026, 10:50:31 AM EDT 0 

----------------------------------------------
blackbox: 6/26/2026, 10:50:31 AM EDT 1 Discord starting: {"newUpdater":true,"releaseChannel":"stable","sentryDist":"stable-linux-x64","sentryRelease":"discord-desktop-f4d9be098c10e29c53815d781d4c3b766741b8e8","version":"1.0.138"}, modulepath: /home/aritz/.config/discord/module_data
blackbox: 6/26/2026, 10:50:31 AM EDT 2 ✅ webContents.created web1 "index.html"
blackbox: 6/26/2026, 10:50:31 AM EDT 3 ✅ window.created win1 "discord"
(electron) 'console-message' arguments are deprecated and will be removed. Please use Event<WebContentsConsoleMessageEventParams> object instead.
10:50:31.413 › splashScreenPreload: signalReady
splashScreen: SPLASH_SCREEN_READY
splashScreen.webContentsSend: SPLASH_SCREEN_QUOTE SPLASH_SCREEN_QUOTE [ 'Hold Tight — Loading Discord' ]
6/26/2026, 10:50:31 AM EDT [Modules] No updates to install
splashScreen: no-pending-updates
6/26/2026, 10:50:31 AM EDT [Modules] Host is up to date.
6/26/2026, 10:50:31 AM EDT [Modules] Checking for module updates at https://discord.com/api/modules/stable/versions.json
splashScreen: checking-for-updates
splashScreen.updateSplashState checking-for-updates checking-for-updates {}
splashScreen.webContentsSend: SPLASH_UPDATE_STATE SPLASH_UPDATE_STATE [ { status: 'checking-for-updates' } ]
10:50:31.422 › splashScreenPreload: onStateUpdate: {"status":"checking-for-updates"}
blackbox: 6/26/2026, 10:50:31 AM EDT 4 ✅ webContents.did-finish-load web1
6/26/2026, 10:50:31 AM EDT [Modules] No module updates available.
splashScreen: update-check-finished true 0 false
splashScreen.launchMainWindow: false
fatal: Error: Cannot find module 'discord_desktop_core'
Require stack:
- /nix/store/swgv4p23g45jkak9znpp036d556rkdbl-discord-1.0.138/opt/Discord/resources/app.asar/bundle.js
Error: Cannot find module 'discord_desktop_core'
Require stack:
- /nix/store/swgv4p23g45jkak9znpp036d556rkdbl-discord-1.0.138/opt/Discord/resources/app.asar/bundle.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1390:15)
    at s._resolveFilename (node:electron/js2c/browser_init:2:129714)
    at defaultResolveImpl (node:internal/modules/cjs/loader:1032:19)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1037:22)
    at Module._load (node:internal/modules/cjs/loader:1199:37)
    at c._load (node:electron/js2c/node_init:2:17993)
    at TracingChannel.traceSync (node:diagnostics_channel:322:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:244:24)
    at Module.require (node:internal/modules/cjs/loader:1470:12)
    at EventEmitter.<anonymous> (/nix/store/swgv4p23g45jkak9znpp036d556rkdbl-discord-1.0.138/opt/Discord/resources/app.asar/bundle.js:10:12284)
splashScreen.updateSplashState launching launching {}
splashScreen.updateSplashState: Windows is null.
blackbox: 6/26/2026, 10:50:31 AM EDT 5 window.closed win1
blackbox: 6/26/2026, 10:50:31 AM EDT 6 quit -1
```
### Additional context

I ran `nix-collect-garbage --delete-old` before discovering this. Being able to undo updates is why I'm using NixOS. Whoops.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.1, NixOS, 26.05 (Yarara), 26.05.3123.667d5cf1c595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/kyxkqg6wydr9c3g87503spqa1mbr7q70-nixos-26.05/nixos`

### Notify maintainers

@Artturin @FlameFlag @Infinidoge @jopejoe1 @Scrumplex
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
GitHub: https://github.com/NixOS/nixpkgs/issues/535698
