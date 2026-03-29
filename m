From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.skanlite: crash with "Could not register app ID"
Date: Sun, 29 Mar 2026 09:30:59 +0000
Message-ID: <504647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504647
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After trying to find devices, the program crashes with "Could not register app ID."

### Steps to reproduce

Creating nix-shell with

`nix-shell -p kdePackages.skanlite`

Then in the shell, running `skanlite`. A window opens, showing "Looking for devices. Please wait." for a while. Then for a very short time (too short to read) something else. Then the window closes.

Running NixOS on unstable with KDE.

When I create the nix-shell with
`nix-shell -p kdePackages.skanlite --pure`
the window looks a bit different but crashes similarly.

### Expected behaviour

skanlite keeps being open, hopefully finding my USB-connected scanner.

### Screenshots

https://github.com/user-attachments/assets/edc88b81-b576-4498-b4d1-eb7ff8064789

### Relevant log output
```console
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
qt.qpa.services: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: App info not found for 'org.kde.skanlite'")
KCrash: Application '.skanlite-wrapped' crashing... crashRecursionCounter = 2
Segmentation fault         (core dumped) skanlite
```
And in pure nix-shell:
```console
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Segmentation fault         (core dumped) skanlite
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.19, NixOS, 26.05 (Yarara), 26.05pre969196.46db2e09e1d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ha66nqxl4sx8smvp63hrq6gwjiwvlzwl-nixos/nixos`

### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504647
