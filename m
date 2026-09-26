From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Sat, 26 Sep 2026 00:18:49 +0000
Message-ID: <563730.rc4109517972@nixpkgs.nixlore.dev>
In-Reply-To: <563730.rc4076355391@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.rc4076355391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4109517972
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhine/package.nix b/pkgs/by-name/rh/rhine/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +      # rhine
> +      gpl3Only
> +
> +      # wayland protocols
> +      mit
> +    ];
> +    mainProgram = "rhine";
> +    platforms = lib.platforms.linux;

@Sivecano Hmm.. at least according to nixpkgs inotify has a unix platform, not just Linux, so that's something: https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/li/libnotify/package.nix#L70.

There is also some precedence for this in the freebsd ports tree, which seems promising: 

https://ports.freebsd.org/cgi/ports.cgi?query=libinotify&stype=all&sektion=all

They have a target for libinotify but not, it would appear, for the river compositor itself:

https://ports.freebsd.org/cgi/ports.cgi?query=river&stype=all&sektion=all

Likewise, river itself says nothing about any platform limitations in its wiki (https://codeberg.org/river/river), but in lieu specific guidance, I'd say we need to follow whatever platform the port of river in nixpkgs declares it can run for. If river ever gets ported to nixbsd or freebsd, I'd be willing to revisit this, but I just don't have the *bsd packaging experience to prove or disprove this for a fact.
