From: "r3quisitevariety" <r3quisitevariety@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Obsidian: Crashes upon launch when using harper x86_64 linux
Date: Tue, 07 Jul 2026 05:28:47 +0000
Message-ID: <539153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539153
X-GitHub-Login: r3quisitevariety
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Obsidian crashes when launched, resulting in an empty placeholder that simply displays my desktop background instead of the app itself. This happens in every DE/compositor I've tested (kde, hyprland, niri).

### Steps to reproduce

1. Start up any WM/DE of choice (kde, hyprland, niri - bug exists universally)
2. Open Obsidian

### Expected behaviour

Obsidian would launch properly and not suddenly disappear into nothingness.

### Screenshots

https://github.com/user-attachments/assets/bcbc28e2-5765-42c8-b717-95229e232fc5

### Relevant log output
```console
[requisite@variety:~]$ obsidian --version
2026-07-07 04:22:35 Loaded main app package /nix/store/3wprmks1ahz3sy7kq2fijjdxg0zb5zqm-obsidian-1.12.7/share/obsidian/obsidian.asar
2026-07-07 04:22:35 Checking for update using Github
2026-07-07 04:22:35 Success.
2026-07-07 04:22:35 Latest version is 1.12.7
2026-07-07 04:22:35 App is up to date.
  #  /proc/self/exe[4324]: void node::wasm_web_api::StartStreamingCompilation(const FunctionCallbackInfo<Value> &) at ../../third_party/electron_node/src/node_wasm_web_api.cc:175
  #  Assertion failed: !impl.IsEmpty()
----- Native stack trace -----
Error sending from webFrameMain:  Error: Render frame was disposed before WebFrameMain could be accessed
    at s._sendInternal (node:electron/js2c/browser_init:2:104398)
    at b._sendInternal (node:electron/js2c/browser_init:2:88435)
    at node:electron/js2c/browser_init:2:119673
    at new Promise (<anonymous>)
    at Object.invokeInWebContents (node:electron/js2c/browser_init:2:119424)
    at b.executeJavaScript (node:electron/js2c/browser_init:2:89391)
Error sending from webFrameMain:  Error: Render frame was disposed before WebFrameMain could be accessed
    at s._sendInternal (node:electron/js2c/browser_init:2:104398)
    at b._sendInternal (node:electron/js2c/browser_init:2:88435)
    at node:electron/js2c/browser_init:2:119673
    at new Promise (<anonymous>)
    at Object.invokeInWebContents (node:electron/js2c/browser_init:2:119424)
    at b.executeJavaScript (node:electron/js2c/browser_init:2:89391)
Error sending from webFrameMain:  Error: Render frame was disposed before WebFrameMain could be accessed
    at s._sendInternal (node:electron/js2c/browser_init:2:104398)
    at b._sendInternal (node:electron/js2c/browser_init:2:88435)
    at node:electron/js2c/browser_init:2:119673
    at new Promise (<anonymous>)
    at Object.invokeInWebContents (node:electron/js2c/browser_init:2:119424)
    at b.executeJavaScript (node:electron/js2c/browser_init:2:89391)
Error sending from webFrameMain:  Error: Render frame was disposed before WebFrameMain could be accessed
    at s._sendInternal (node:electron/js2c/browser_init:2:104398)
    at b._sendInternal (node:electron/js2c/browser_init:2:88435)
    at node:electron/js2c/browser_init:2:119673
    at new Promise (<anonymous>)
    at Object.invokeInWebContents (node:electron/js2c/browser_init:2:119424)
    at b.executeJavaScript (node:electron/js2c/browser_init:2:89391)
Error sending from webFrameMain:  Error: Render frame was disposed before WebFrameMain could be accessed
    at s._sendInternal (node:electron/js2c/browser_init:2:104398)
    at b._sendInternal (node:electron/js2c/browser_init:2:88435)
    at node:electron/js2c/browser_init:2:119673
    at new Promise (<anonymous>)
    at Object.invokeInWebContents (node:electron/js2c/browser_init:2:119424)
    at b.executeJavaScript (node:electron/js2c/browser_init:2:89391)
Error sending from webFrameMain:  Error: Render frame was disposed before WebFrameMain could be accessed
    at s._sendInternal (node:electron/js2c/browser_init:2:104398)
    at b._sendInternal (node:electron/js2c/browser_init:2:88435)
    at node:electron/js2c/browser_init:2:119673
    at new Promise (<anonymous>)
    at Object.invokeInWebContents (node:electron/js2c/browser_init:2:119424)
    at b.executeJavaScript (node:electron/js2c/browser_init:2:89391)
Error sending from webFrameMain:  Error: Render frame was disposed before WebFrameMain could be accessed
    at s._sendInternal (node:electron/js2c/browser_init:2:104398)
    at b._sendInternal (node:electron/js2c/browser_init:2:88435)
    at node:electron/js2c/browser_init:2:119673
    at new Promise (<anonymous>)
    at Object.invokeInWebContents (node:electron/js2c/browser_init:2:119424)
    at b.executeJavaScript (node:electron/js2c/browser_init:2:89391)
```
### Additional context

- I have an acer nitro 5 with a 4060 dgpu and PRIME offload. If you are curious you can check my nixos dotfiles on my github and perhaps parse the problem from there.
- Judging from the obsidian releases on github, the version of obsidian itself hasn't actually changed since my last nixpkgs update (when obsidian was still working), meaning the issue might not be with the package itself but something else that got updated on nixpkgs.
- i updated nixpkgs the same day this issue was created (might not show in my dotfiles yet because i havent pushed the updated flake.lock to remote).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/requisite/.config/nix/nix.conf:/home/requisite/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/requisite/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/requisite/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/requisite/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/requisite/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8blrma7l3qk6qf1jp45cxrnfsh8siyhg-lix-2.94.2/share`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

### Notify maintainers

@ConradMearns
@zaninime
@kashw2
@w-lfchen
@Prince213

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
GitHub: https://github.com/NixOS/nixpkgs/issues/539153
