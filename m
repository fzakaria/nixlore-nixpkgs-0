From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: `extraLocaleSettings.LOCALE` doesn't install packages when valid
Date: Sun, 29 Mar 2026 20:13:49 +0000
Message-ID: <504742.c4151005845@nixpkgs.nixlore.dev>
In-Reply-To: <504742@nixpkgs.nixlore.dev>
References: <504742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504742#issuecomment-4151005845
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding my two cents since I started the discussion responsible for [adding that comment](https://github.com/NixOS/nixpkgs/commit/82dfbe95f55235c5b5df6ac5b24f6d3c822b19df) and I learned some things from that.

The present situation is perfectly fine, actually, since LANGUAGE, strictly speaking, doesn't have anything to do with locales (as in, the locale functionality of the C library). It is used by the gettext library to specify languages, but it works perfectly well without it since it doesn't depend on having the locale available in the C library.

E.g. if you are on GNOME, you can open a Czech-translated version of Settings, regardless of whether you have a Czech locale installed, like so:
```
LANGUAGE='cs:en_GB:en_US' gnome-control-center
```

In the previous discussion on this I mentioned that a matching locale for LC\_CTYPE must be provided, but that was just me misreading gettext docs.
