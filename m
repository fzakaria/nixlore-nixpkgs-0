From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: telegram-desktop
Date: Sun, 10 May 2026 03:28:08 +0000
Message-ID: <518564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518564
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

on master branch

```
nix build .#telegram-desktop
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/328693815

### Relevant log output

```console
error: Cannot build '/nix/store/wwg4x30glc3mxn4pbdai0bvf4n3x15wm-telegram-desktop-unwrapped-6.7.8.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/rrxckmbdwi58iw6pajb2285jy5bwjdpx-telegram-desktop-unwrapped-6.7.8
       Last 25 log lines:
       >       |                                                 ^
       > /nix/var/nix/builds/nix-75904-819118650/source/Telegram/SourceFiles/platform/mac/global_menu_mac.mm:367:30: error: no member named 'CopyRole' in 'QAction'; did you mean 'NoRole'?
       >   367 |         _copy->setMenuRole(QAction::CopyRole);
       >       |                            ~~~~~~~~~^~~~~~~~
       >       |                                     NoRole
       > /nix/store/20dqfwlhk76z6ajqm7gqxmbgjzyfb4nv-qtbase-6.11.0/lib/QtGui.framework/Headers/qaction.h:61:21: note: 'NoRole' declared here
       >    61 |     enum MenuRole { NoRole = 0, TextHeuristicRole, ApplicationSpecificRole, AboutQtRole,
       >       |                     ^
       > /nix/var/nix/builds/nix-75904-819118650/source/Telegram/SourceFiles/platform/mac/global_menu_mac.mm:376:31: error: no member named 'PasteRole' in 'QAction'
       >   376 |         _paste->setMenuRole(QAction::PasteRole);
       >       |                             ~~~~~~~~~^
       > /nix/var/nix/builds/nix-75904-819118650/source/Telegram/SourceFiles/platform/mac/global_menu_mac.mm:453:35: error: no member named 'SelectAllRole' in 'QAction'
       >   453 |         _selectAll->setMenuRole(QAction::SelectAllRole);
       >       |                                 ~~~~~~~~~^
       > 4 errors generated.
       > [1436/1610] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/passport/passport_form_controller.cpp.o
       > [1437/1610] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/payments/payments_reaction_process.cpp.o
       > [1438/1610] Building OBJCXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/platform/mac/overlay_widget_mac.mm.o
       > [1439/1610] Building OBJCXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/platform/mac/specific_mac_p.mm.o
       > [1440/1610] Building OBJCXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/platform/mac/notifications_manager_mac.mm.o
       > [1441/1610] Building OBJCXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/platform/mac/window_title_mac.mm.o
       > [1442/1610] Building OBJCXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/platform/mac/specific_mac.mm.o
       > [1443/1610] Building OBJCXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/platform/mac/main_window_mac.mm.o
       > [1444/1610] Building OBJCXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/platform/mac/tray_mac.mm.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/wwg4x30glc3mxn4pbdai0bvf4n3x15wm-telegram-desktop-unwrapped-6.7.8.drv
error: Cannot build '/nix/store/ya69xgrq1148i7wpskxgadfd6m7x2nq1-telegram-desktop-6.7.8.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zl5iyr18il5539j33188101f0b273ygb-telegram-desktop-6.7.8
error: Build failed due to failed dependency
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/user/.config/nix/nix.conf:/Users/user/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/gxpdrn2sw1xpymxmsrxc7c706b7higws-lix-2.94.0/share`
 - nixpkgs: `/nix/store/rjxhlvwbm982565wvhas8n4r12c4jc00-nixpkgs-patched`


### Notify maintainers

@NickCao

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518564
