From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lomiri.lomiri-ui-extras: Wrong path to CUPS' default-testpage.pdf
Date: Wed, 16 Sep 2026 01:43:49 +0000
Message-ID: <563744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563744
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

At some point, a default printer `_tmp` seems to have gotten registered in the basic CUPS setup? The check for the printer subpage in `nixosTests.lomiri-system-settings` is failing because the page no longer says "No printers registered", so I'm poking around in the now-working menu.

Clicking on printer brings up this screen:

https://github.com/user-attachments/assets/e84dc423-2a26-4ddb-b14e-ad46e81e621d

`Manage Print Jobs` fails because we're still lacking `lomiri-printing-app`. That's fine for now.
```
machine # [ 1470.770825] xsession[2153]: xdg-open: no method available for opening 'printing:///queue?printer-name=_tmp'
```
`Print test page` prints to the terminal:
```
machine # [ 1506.611907] xsession[915]: void Printers::printTestPage(const QString&) Could not find test page.
```
Message comes from `lomiri-ui-extras`'s `Lomiri.Components.Extras.Printers` component:

https://gitlab.com/ubports/development/core/lomiri-ui-extras/-/blob/be731886d1619b499470491f174de7704eef7f21/modules/Lomiri/Components/Extras/Printers/printers/printers.cpp#L395

The path [here](https://gitlab.com/ubports/development/core/lomiri-ui-extras/-/blob/be731886d1619b499470491f174de7704eef7f21/modules/Lomiri/Components/Extras/Printers/printers/printers.cpp#L385-387) seems to need patching so our `default-testpage.pdf` can be found.

https://github.com/NixOS/nixpkgs/blob/c645ff4d8154630080b8419f0e71844d73b45918/nixos/modules/services/printing/cupsd.nix#L403-L405

### Steps to reproduce

1. Build `nixosTests.lomiri-system-settings.driverInteractive`
2. `start_all()` the machine
3. Right click in icewm -> System -> System Settings
4. Navigate to `Printing` section
5. Click on the `_tmp` printer
6. Click `Print test page`

### Expected behaviour

Shouldn't complain about being unable to find the test page. Not sure what'll happen after that…

### Screenshots

See "Describe the bug" section.

### Relevant log output
```console
See "Describe the bug" section.
```
### Additional context

Context above should be enough I think.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.05 (Yarara), 26.05.7813.0dd31db7e6db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/puna/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/puna/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/puna/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/puna/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/puna/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/fpgipd6khca5m6zz7gk769c6b6f0gpzn-gnome-settings-daemon-50.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/n7l29k3n3sc8c59h9fzrmc05dh3pv3cx-lix-2.95.2/share`
 - channels(bt1cn): `"unstable"`
 - channels(root): `"nixos-26.05, unstable"`
 - nixpkgs: `/home/puna/Development/nixpkgs`

### Notify maintainers

@OPNA2608 (me :p)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSU@OPNA2608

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
GitHub: https://github.com/NixOS/nixpkgs/issues/563744
