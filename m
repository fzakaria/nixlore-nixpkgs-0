From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solaar: 1.1.14 -> 1.1.16 and add upower
Date: Thu, 30 Oct 2025 21:35:45 +0000
Message-ID: <457096.rc2479590232@nixpkgs.nixlore.dev>
In-Reply-To: <457096.patch.5bc3ce77731b@nixpkgs.nixlore.dev>
References: <457096@nixpkgs.nixlore.dev> <457096.patch.5bc3ce77731b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457096#discussion_r2479590232
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solaar/package.nix b/pkgs/by-name/so/solaar/package.nix
> @@ -42,6 +43,7 @@ python3Packages.buildPythonApplication rec {
>    buildInputs = [
>      libappindicator
>      librsvg
> +    upower

It seems that `upower` is listed as an optional dependency for the debian version, but a number of other similar packages here also seem to include it. E.g:

- https://launchpad.net/~solaar-unifying/+archive/ubuntu/stable/+packages
```
# solaar_1.1.16+202510301932~ubuntu25.04.1_all.deb/control.tar/zst/control
Package: solaar
Version: 1.1.16+202510301932~ubuntu25.04.1
Architecture: all
Maintainer: Stephen Kitt <skitt@debian.org>
Installed-Size: 1996
Depends: debconf (>= 0.5) | debconf-2.0, udev, passwd | adduser, gir1.2-ayatanaappindicator3-0.1, gir1.2-gtk-3.0, gir1.2-notify-0.7, python3-dbus, python3-evdev, python3-gi, python3-psutil, python3-pyudev, python3-typing-extensions, python3-xlib, python3-yaml, python3:any
Recommends: upower
Section: misc
Priority: optional
Homepage: https://pwr-solaar.github.io/Solaar/
Description: Logitech Unifying Receiver peripherals manager for Linux
 Solaar is a Linux device manager for Logitech's Unifying Receiver wireless
 peripherals. It is able to pair/unpair devices to the receiver, and for
 some devices to read battery status.
```
