From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for NixOS tests breakage after Dovecot 2.4/config changes
Date: Mon, 20 Apr 2026 19:08:21 +0000
Message-ID: <509564.c4283568080@nixpkgs.nixlore.dev>
In-Reply-To: <509564@nixpkgs.nixlore.dev>
References: <509564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509564#issuecomment-4283568080
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: Flatcurve is now part of 2.4, no need for fts-flatcurve package anymore.




> You want `config.services.dovecot2.package.passthru.dovecot_pigeonhole`, so that it matches your package version.

Thank you. I decided to migrate to 2.4, but now i get the same problem the other way around with flatcurve

```
Apr 20 20:40:59 myhost dovecot[2921858]: lmtp(2922055): Fatal: Raw user initialization failed: Couldn't load required plugin /run/current-system/sw/lib/dovecot/modules/lib21_fts_flatcurve_plugin.so: dlopen() failed: /run/current-system/sw/lib/dovecot/modules/lib21_fts_flatcurve_plugin.so: undefined symbol: mail_user_plugin_getenv_bool (trying to load modules: sieve fts fts_flatcurve)
```
