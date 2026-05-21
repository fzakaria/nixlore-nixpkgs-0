From: "ItsShamed" <ItsShamed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unofficial-homestuck-collection: mods' styles can't compile
Date: Thu, 21 May 2026 22:39:52 +0000
Message-ID: <522822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522822
X-GitHub-Login: ItsShamed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Mods that inject/compile SASS/(S)CSS styling at runtime can't start up properly. This is due to the vendored `sass.js` dependency that relies on the `remote` module from Electron that has been removed since Electron 14[^1] and is not present with native Electron (since we bypass the upstream Electron requirement).

[^1]: https://www.electronjs.org/docs/latest/breaking-changes#removed-remote-module

This ghost symptom doesn't appear at build time because build time uses `node-sass` which may work differently.

### Steps to reproduce

1. Download [readmspa] (or any other mod that fill the `styles` property in their mod manifest): `curl -fSL https://github.com/GiovanH/tuhc-readmspa/archive/refs/tags/1.0.zip -o $HOME/.local/share/homestuck/assets/mods/readmspa.zip`
2. Activate it in the reader
3. Reload reader
4. Wait for reload and unhandled exception

[readmspa]: https://github.com/GiovanH/tuhc-readmspa

### Expected behaviour

Such mods should be working

### Screenshots

https://github.com/user-attachments/assets/c0e6b9a0-3eb3-4582-a5fd-f74deb6e3931

https://github.com/user-attachments/assets/3098a73d-03d5-42c3-9280-9a941d4a6203

### Relevant log output
```console
[2026-05-22 00:31:24.389] [info]  (settings)            List change requires archive reload [ 'tuhc-readmspa-1.0', 'tuhc-readmspa-1.0' ]
[2026-05-22 00:31:27.172] [info]  (Resources) Resources initialized to http://127.0.0.1:45627/
[2026-05-22 00:31:27.291] [info]  (oddities)  undefined
[2026-05-22 00:31:27.301] [info]  (oddities)  undefined
[2026-05-22 00:31:27.370] [warn]  (HomestuckCollection) App.vue:tabTheme: No active tab! Using default
[2026-05-22 00:31:27.401] [info]  (HomestuckCollection) Requesting icon change to @/icons/icon
[2026-05-22 00:31:27.454] [warn]  (Mods)                uhc-semantic-master: the 'version' property is deprecated. Use 'modVersion' and 'minAppVersion' instead.
[2026-05-22 00:31:27.454] [warn]  (Mods)                click.js: the 'version' property is deprecated. Use 'modVersion' and 'minAppVersion' instead.
[2026-05-22 00:31:27.455] [info]  (Mods)                Mod choices loaded
[2026-05-22 00:31:27.456] [debug] (Mods)                [
  'serial.js',
  'uhc-semantic-master',
  'neko',
  'tuhc-readmspa-1.0',
  'click.js',
  'oddities'
]
[2026-05-22 00:31:27.798] [debug] (Mods)                READ_MODS
[2026-05-22 00:31:27.815] [info]  (oddities)            undefined
[2026-05-22 00:31:27.821] [debug] (Mods)                Baking routes for [
  'serial.js',
  'oddities',
  'tuhc-readmspa-1.0',
  'neko',
  'click.js',
  '_twoToThree',
  '_replaybound',
  '_hqAudio'
]
[2026-05-22 00:31:27.823] [debug] (Mods)                _hqAudio editing archive
[2026-05-22 00:31:27.826] [debug] (Mods)                _replaybound initializing
[2026-05-22 00:31:27.828] [debug] (Mods)                _twoToThree initializing
[2026-05-22 00:31:27.887] [debug] (Mods)                _twoToThree editing story
[2026-05-22 00:31:27.887] [debug] (Mods)                _twoToThree editing archive
[2026-05-22 00:31:27.901] [debug] (Mods)                click.js initializing
[2026-05-22 00:31:27.902] [debug] (Mods)                neko initializing
[2026-05-22 00:31:27.904] [debug] (Mods)                tuhc-readmspa-1.0 initializing
[2026-05-22 00:31:27.935] [debug] (Mods)                tuhc-readmspa-1.0 adding footnotes
[2026-05-22 00:31:27.935] [info]  (Mods)                readmspa Loading footnotes from object
[2026-05-22 00:31:27.937] [debug] (Mods)                oddities initializing
[2026-05-22 00:31:27.938] [debug] (Mods)                oddities editing story
[2026-05-22 00:31:27.939] [debug] (Mods)                oddities editing archive
[2026-05-22 00:31:27.942] [debug] (Mods)                serial.js initializing
[2026-05-22 00:31:27.944] [debug] (Mods)                serial.js editing story
[2026-05-22 00:31:27.944] [debug] (Mods)                serial.js editing archive
[2026-05-22 00:31:27.945] [debug] (Mods)                BAKE_ROUTES
[2026-05-22 00:31:27.947] [debug] (Mods)                MODS_DONE
[2026-05-22 00:31:28.127] [warn]  (pageFooter)          Couldn't read root theme? undefined
[2026-05-22 00:31:28.390] [info]  (NewReaderControls)   pageInput undefined 006468 006468
[2026-05-22 00:31:28.471] [debug] (Mods)                Routing assets://mod/neko/vriskaimg.png to assets://mods/neko/vriskaimg.png
[2026-05-22 00:31:29.729] [error]                       Unhandled Exception UnhandledRejection TypeError: Cannot read properties of undefined (reading 'app')
    at eval (webpack-internal:///c152:26:49)
    at Object.eval (webpack-internal:///c152:59:3)
    at eval (webpack-internal:///c152:11:37)
    at eval (webpack-internal:///c152:14:2)
    at Object.c152 (app://./js/chunk-2d216041.078f4089.js:1:129)
    at n (app://./js/app~5a11b65b.4aa29e07.js:1:2865)
    at n.t (app://./js/app~5a11b65b.4aa29e07.js:1:8110)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.20260505.0c88e1f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/tsrk/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/tsrk/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/tsrk/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/tsrk/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/tsrk/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/04fzclc8sa1ziv056i3ljnj9qy5kabay-lix-2.93.4/share`
 - nixpkgs: `/nix/store/6506wv90034i61g33h3i7jn1bv2fqm8a-source`

### Notify maintainers

@kenshineto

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
GitHub: https://github.com/NixOS/nixpkgs/issues/522822
