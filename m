From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i18n: handle C locale better
Date: Sun, 18 Jan 2026 13:55:44 +0000
Message-ID: <460010.r3675491958@nixpkgs.nixlore.dev>
In-Reply-To: <460010@nixpkgs.nixlore.dev>
References: <460010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460010#pullrequestreview-3675491958
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on my config. No breaking changes so far.

Regarding locales, this is what I've tested with:

```nix
{ config, lib, ... }:
{
    i18n = {
      supportedLocales = [ "all" ];
      defaultLocale = "en_UK.UTF-8";
      extraLocaleSettings = {
        LANG = "en_US.UTF-8";
        LC_CTYPE = config.i18n.defaultLocale;
        LC_NUMERIC = config.i18n.defaultLocale;
        LC_TIME = config.i18n.defaultLocale;
        LC_COLLATE = config.i18n.defaultLocale;
        LC_MONETARY = config.i18n.defaultLocale;
        LC_MESSAGES = config.ngc-defaults.localeLang;
        LC_PAPER = config.i18n.defaultLocale;
        LC_NAME = config.i18n.defaultLocale;
        LC_ADDRESS = config.i18n.defaultLocale;
        LC_TELEPHONE = config.i18n.defaultLocale;
        LC_MEASUREMENT = config.i18n.defaultLocale;
        LC_IDENTIFICATION = config.i18n.defaultLocale;
      };
    };
}
```

Reviewed-by: hustlerone <hustlerone@users.noreply.github.com>
