From: "maxlm128" <maxlm128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/vesktop: vencord.useSystem broken
Date: Sat, 07 Nov 2026 23:39:16 +0000
Message-ID: <584740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584740
X-GitHub-Login: maxlm128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When starting vesktop, I consistently get into a white screen and it doesn't ever proceed into a usable UI.

Removing `useSystem = true;` fixes it. Restarting vesktop via the tray or completely resetting its data via the tray has no effect.

### Steps to reproduce

1. Install vesktop and enable vencord.useSystem:
`
programs.vesktop = {
    enable = true;
    package = pkgs-unstable.vesktop;
    vencord = {
      useSystem = true;
    };
  };
`
2. Start vesktop
3. Stare at a bright white screen, investigate error with Ctrl+Shift+i

### Expected behaviour

Starting vesktop should get me into a usable UI, even when using `useSystem = true;`

### Screenshots

https://github.com/user-attachments/assets/31bba595-42c6-4bd9-9b20-93f5667c12f4

### Relevant log output
```console
Logger.ts:40  Vencord   PluginManager  Starting plugins (stage Init)
Logger.ts:40  Vencord   PluginManager  Starting plugin NoTrack
Logger.ts:40  Vencord   Vesktop  read if cute :3
Logger.ts:40  Vencord   Vesktop  Vesktop v1.6.8
Logger.ts:40  Vencord   NoTrack  Disabling Sentry by erroring its WebpackInstance
noTrack.ts:125 Uncaught Error: Sentry successfully disabled
    at l.set (noTrack.ts:130:23)
    at sentry.3f3faeb219c8d47d.js:1:2901
    at sentry.3f3faeb219c8d47d.js:1:4175
Logger.ts:40  Vencord   WebpackPatcher  Main WebpackInstance found in web.72656029554c0370.js, initializing internal references to WebpackRequire
Logger.ts:40  Vencord   WebpackPatcher  Found Webpack module factories in web.72656029554c0370.js
patchWebpack.ts:422 Uncaught TypeError: i.A is not a constructor
    at 329563 (web.72656029554c0370.js:81:117746)
    at XS (patchWebpack.ts:418:40)
    at Object.apply (patchWebpack.ts:264:16)
    at p (web.72656029554c0370.js:256:475748)
    at web.72656029554c0370.js:256:710265
    at p.O (web.72656029554c0370.js:256:697034)
    at web.72656029554c0370.js:256:710280
    at web.72656029554c0370.js:256:710286
Logger.ts:40  Vencord   PluginManager  Starting plugins (stage DOMContentLoaded)
Logger.ts:40  Vencord   PluginManager  Starting plugin FixDiscordCss
VM3 sandbox_bundle:2 Electron Security Warning (Insecure Content-Security-Policy) This renderer process has either no Content Security
  Policy set or a policy with "unsafe-eval" enabled. This exposes users of
  this app to unnecessary security risks.

For more information and help, consult
https://electronjs.org/docs/tutorial/security.
This warning will not show up
once the app is packaged.
(anonymous) @ VM3 sandbox_bundle:2
```
### Additional context

I am using hyprland. I use both stable and unstable in my nixos config. Therefore, my modules are from stable while I use vesktop from unstable.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.05 (Yarara), 26.05.20261105.c56a87d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/qyccs9pc22b3fvl2lxia3jagcg97dn48-source`

### Notify maintainers

@Flameopathic
@LilleAila

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/584740
