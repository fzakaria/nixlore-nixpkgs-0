From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-calculator: currency exchange rates do not load
Date: Mon, 31 Aug 2026 12:32:37 +0000
Message-ID: <558094.c5478414285@nixpkgs.nixlore.dev>
In-Reply-To: <558094@nixpkgs.nixlore.dev>
References: <558094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558094#issuecomment-5478414285
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a problem with most GNOME configs because the GNOME module sets `services.gnome.glib-networking.enable = true` by default. Try clearing `~/.cache/gnome-calculator` and then launching gnome-calculator with `GIO_EXTRA_MODULES=`, it should trigger the error.

And it does look like https://github.com/NixOS/nixpkgs/pull/476875 confused the package. Or at least I don't have any other explanation for it.

Anyway, fix is in https://github.com/NixOS/nixpkgs/pull/558373 :)
