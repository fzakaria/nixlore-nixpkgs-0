From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: Can't set default locale
Date: Wed, 24 Sep 2025 23:27:00 +0000
Message-ID: <445666.c3331002679@nixpkgs.nixlore.dev>
In-Reply-To: <445666@nixpkgs.nixlore.dev>
References: <445666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445666#issuecomment-3331002679
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I found your config and _that_ produces the reported error. Odd.

EDIT: Here's the actual reproducer:

```nix
  i18n.defaultLocale = "eo";
  console.useXkbConfig = true;
  services.xserver.xkb = {
    layout = "us";
    variant = "colemak";
  };
```

Seems this is a duplicate issue and `i18n.extraLocales` is unrelated. This issue should be closed.
