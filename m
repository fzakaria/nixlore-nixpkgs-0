From: "railwhale" <railwhale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/services/desktop-managers/plasma6 : "Region & Language" system settings GUI menu doesn't work with `i18n`
Date: Thu, 04 Jun 2026 21:26:28 +0000
Message-ID: <504794.c4626227169@nixpkgs.nixlore.dev>
In-Reply-To: <504794@nixpkgs.nixlore.dev>
References: <504794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504794#issuecomment-4626227169
X-GitHub-Login: railwhale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a dirty workaround to get this working, and put it on the [wiki](https://wiki.nixos.org/wiki/KDE?useskin=vector-2022#No_available_locale_settings_in_the_Plasma_system_settings).
```nix
{ pkgs, ... }:
{
  i18n = {
    extraLocales = "all";
    imperativeLocale = true; # Unknown if needed (system settings sets user-level override?)
  };
  environment = {
    systemPackages = [ pkgs.stdenv.cc.libc.out ]; # this derivation contains the locales
    pathsToLink = [ "/share/i18n" ];
  };
}
```
Switch, then run
```bash
sudo mkdir -p /usr/share/i18n
sudo ln -s /run/current-system/sw/share/i18n/locales /usr/share/i18n/locales
```
