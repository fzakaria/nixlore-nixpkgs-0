From: "tom-ricci" <tom-ricci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.idea: dialogs do not display properly
Date: Sat, 13 Jun 2026 01:00:52 +0000
Message-ID: <531200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531200
X-GitHub-Login: tom-ricci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I just updated my default channel (the one that refers to the default pkgs attribute in a module's input attrset) from 25.11 to unstable. After updating to unstable, IDEA no longer positions all dialogs/tooltips in the center. Certain dialogs like the global find/replace dialog are positioned in the middle, but other ones like search everywhere and the recents list are positioned at the bottom right of the IDEA window. Also, certain dialogs sometimes flash white for a frame before rendering their content.

Notably, in my config, IDEA has been sourced from unstable for months:

```nix
{
  lib,
  config,
  options,
  pkgs,
  pkgs-unstable,
  ...
}:
{
  # ...
  environment.systemPackages = [
    pkgs-unstable.jetbrains.idea
  ];
  # ...
}
```

Although I only started noticing this behavior after I updated the rest of the packages on my system to unstable.

I assume there's something up with the way IDEA's being packaged that causes it to rely on some globally set state (like, environment variables or something) that used to work before but now no longer works.

Video of the dialog positioning issue:
https://youtu.be/X9YN6USsPio

I would like to include a video of the dialog flashing issue, however OBS caps out at recording at 120fps, and I can't actually catch it flashing white in the video because my display runs at 144. However, generally, it flashes when you haven't opened a dialog in a little while or when you open a dialog right after you opened a file or another docked window in the IDE.





### Steps to reproduce

1. Update to unstable (I can't share the entire config, sorry, but I'm running GNOME 50 on Wayland, and IDEA's running Wayland natively)
2. Shift+Shift to open search everywhere, and notice it's not positioned properly
3. Ctrl+Q on a symbol to open the documentation panel, and notice it flashes white for a single frame

### Expected behaviour

Dialogs to be positioned as they were originally (in the middle of the screen), and dialogs to load without flashing

### Screenshots

_No response_

### Relevant log output

```console
No logs get printed to stdout or stderr when performing one of the actions that exhibits the behavior
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260610.9ae611a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/gw7fxaw8z5szcqlzyzcnrshzi60zj664-source`
```

### Notify maintainers


@gytis-ivaskevicius @tymscar @leona-ya @theCapypara @jamesward 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/531200
