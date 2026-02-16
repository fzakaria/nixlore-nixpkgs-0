From: "sunworms" <sunworms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: okular: missing gschemas
Date: Mon, 16 Feb 2026 05:47:37 +0000
Message-ID: <490941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490941
X-GitHub-Login: sunworms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Trying to open a file dialog leads to okular crashing with:
```
(okular:40726): GLib-GIO-ERROR **: 10:49:58.451: No GSettings schemas are installed on the system
```
### Steps to reproduce

- Open okular (on a non-Plasma DE/WM)
- Click on `File -> Open...`
- Crash

### Expected behaviour

File dialog should open without any crashing

### Screenshots

https://github.com/user-attachments/assets/1d0bd3ed-d733-473b-91e6-a2ee25c1f3a1

### Relevant log output
```console
❯ nix run -f '<nixpkgs>' kdePackages.okular
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
qt.qpa.services: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: Connection already associated with an application ID")

(okular:42889): GLib-GIO-ERROR **: 11:00:57.465: No GSettings schemas are installed on the system
fish: Job 1, 'nix run -f '<nixpkgs>' kdePacka…' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
### Additional context

- Okular works as expected on Plasma
- Probably related to #23474

### System metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.0, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34pre20251217_b6add8dc`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`
```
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
GitHub: https://github.com/NixOS/nixpkgs/issues/490941
