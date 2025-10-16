From: "mateowoetam" <mateowoetam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librewolf: launch failure
Date: Thu, 16 Oct 2025 02:15:36 +0000
Message-ID: <452453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452453
X-GitHub-Login: mateowoetam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Issues in **librewolf** specifically regarding locale settings and video acceleration.

### Key Warnings

1. **Locale Warnings**:
   - **glib Warning**: Indicates that the locale is unsupported, defaulting to the 'C' locale, which may affect localization features.
   - **Gtk Warning**: Similar message suggests GTK may also encounter localization-related issues.

2. **Video Acceleration (VA-API Info)**:
   - Successful initialization of video acceleration is confirmed with the detection of necessary driver support.

### Steps to reproduce

have librewolf installed in Nixos 25.11 throug `environment = {
    systemPackages = with pkgs; [  librewolf ];` or `librewolf-wayland` and have this in your configuration:
```
  i18n = {
    defaultLocale = "en_US.UTF-8";
};
```
### Expected behaviour

it should not error and launch

### Screenshots

_No response_

### Relevant log output
```console
~ ❱ librewolf
[17423, Main Thread] WARNING: Locale not supported by C library.
	Using the fallback 'C' locale.: 'glib warning', file /build/firefox-143.0.4/toolkit/xre/nsSigHandlers.cpp:201

(librewolf:17423): Gtk-WARNING **: 20:16:26.447: Locale not supported by C library.
	Using the fallback 'C' locale.
Missing chrome or resource URL: resource://gre/defaults/autoconfig/prefcalls.js
The installation seems to be incomplete.
Please check your hardware and disk setup
and/or re-install.
fish: Job 1, 'librewolf' terminated by signal SIGSEGV (Address boundary error)
```
### Additional context

I've been having issues with locale when rebuilding my configuration:
```
/e/nixos 2m 35.4s ❱ nh os switch -a -d auto --cores 10 --repair --accept-flake-config -u
> Updating all flake inputs
> Building NixOS configuration
Finished at 20:05:17 after 2m7s
<<< /run/current-system
>>> /nix/store/fn8yl1zfs3x3nklklyp1yymxlvmjdkqm-nixos-system-nixos-25.11.20251015.544961d

> No version or size changes.
> Apply the config? Yes
> Activating configuration
doas (user@nixos) password:
activating the configuration...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
	LANGUAGE = "en_GB",
	LC_ALL = (unset),
	LC_CTYPE = (unset),
	LC_NUMERIC = (unset),
	LC_COLLATE = (unset),
	LC_TIME = "en_DE.UTF-8",
	LC_MESSAGES = (unset),
	LC_MONETARY = (unset),
	LC_ADDRESS = (unset),
	LC_IDENTIFICATION = (unset),
	LC_MEASUREMENT = (unset),
	LC_PAPER = (unset),
	LC_TELEPHONE = (unset),
	LC_NAME = (unset),
	LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to a fallback locale ("en_US.UTF-8").
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
	LANGUAGE = "en_GB",
	LC_ALL = (unset),
	LC_CTYPE = (unset),
	LC_NUMERIC = (unset),
	LC_COLLATE = (unset),
	LC_TIME = "en_DE.UTF-8",
	LC_MESSAGES = (unset),
	LC_MONETARY = (unset),
	LC_ADDRESS = (unset),
	LC_IDENTIFICATION = (unset),
	LC_MEASUREMENT = (unset),
	LC_PAPER = (unset),
	LC_TELEPHONE = (unset),
	LC_NAME = (unset),
	LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to a fallback locale ("en_US.UTF-8").
reloading user units for user...
restarting sysinit-reactivation.target
the following new units were started: NetworkManager-dispatcher.service
> Adding configuration to bootloader
Installing Lanzaboote to "/boot"...
Collecting garbage...
Successfully installed Lanzaboote.
/e/nixos 2m 21.6s ❱
```
configuration.nix locale part:
```
  i18n = {
    defaultLocale = "en_US.UTF-8";
};
```
### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.1-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251015.544961d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-24.05.tar.gz, nixos"`
 - nixpkgs: `/nix/store/rcsmdj802sk3w9l8m0b0bvdy0jiw2wgr-source
 ```
### Notify maintainers

@squalus
@dwrege
@fpletz
@grimmauld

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
GitHub: https://github.com/NixOS/nixpkgs/issues/452453
