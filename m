From: "behrangsa" <behrangsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.persian-calendar: Error: Requiring Clutter, version none: Typelib file for namespace 'Clutter' (any version) not found
Date: Tue, 16 Sep 2025 14:03:23 +0000
Message-ID: <443445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443445
X-GitHub-Login: behrangsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I installed this Gnome Extension:
```bash
$ nix search nixpkgs# gnomeExtensions.persian-calendar
* legacyPackages.x86_64-linux.gnomeExtensions.persian-calendar (119)
  🗓️ Displays Persian (Iranian/Jalali) calendar in the top panel
```
It has a Settings button in the Extensions app. If you click on it, it throws an exception:

> The settings of extension PersianCalendar@oxygenws.com had an error:
>```
> Error: Requiring Clutter, version none: Typelib file for namespace 'Clutter' (any version) not found
> 
> Stack trace:
>   require@resource:///org/gnome/gjs/modules/esm/gi.js:16:28
>   @gi://Clutter:3:25
>   _init/GLib.MainLoop.prototype.runAsync/</<@resource:///org/gnome/gjs/modules/core/overrides/GLib.js:263:34
>  
>```
### Steps to reproduce

1. Install the Extension:
   ```bash
   $ cat /etc/nixos/configuration.nix
   environment.systemPackages = with pkgs; [
    # ...

    # gnome
    gnome-shell
    gnome-tweaks
    gnomeExtensions.persian-calendar
    gnomeExtensions.gtile
    gnomeExtensions.dash-to-dock
    gnomeExtensions.gsconnect
    gnomeExtensions.user-themes
    gnomeExtensions.just-perfection
    gnomeExtensions.vitals
    gnomeExtensions.blur-my-shell
    gnomeExtensions.caffeine
   ```
2. Restart the system
3. Click on the Settings button

https://github.com/user-attachments/assets/784df4c3-c7bb-46e0-916e-e5cc8fc9aab2

4. It will lead to an exception, preventing customizing the extension
https://github.com/user-attachments/assets/6573d781-94e8-4ad6-a3a9-16512d878e78

### Expected behaviour

No exception thrown

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I've also opened a ticket on the extension's repo: https://github.com/omid/Persian-Calendar-for-Gnome-Shell/issues/168

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.6, NixOS, 25.05 (Warbler), 25.05.809711.8cd5ce828d5d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/kkqk4a5xd2mxl6lgzgx34p31yyxirq71-nixos-25.05.809711.8cd5ce828d5d/nixos`

### Notify maintainers

@honnip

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
GitHub: https://github.com/NixOS/nixpkgs/issues/443445
