From: "ReStranger" <ReStranger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: cache missing
Date: Wed, 04 Mar 2026 13:30:58 +0000
Message-ID: <496008.c3997572372@nixpkgs.nixlore.dev>
In-Reply-To: <496008@nixpkgs.nixlore.dev>
References: <496008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496008#issuecomment-3997572372
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't know how to call this other than directly installing the system…
> 
> From nixpkgs checkout with `nix-build`
> 
> $ cd nixpkgs
> $ nix-build -A inkscape --no-out-link
> /nix/store/2wxjxkxnyxy72sz4cb2p8l7b8kj5clvy-inkscape-1.4.3
> 
> From nixpkgs checkout with `nix repl`
> 
> $ cd nixpkgs
> $ nix repl --file default.nix
> Nix 2.31.3
> …
> nix-repl> :b inkscape
> 
> This derivation produced the following outputs:
>   man -> /nix/store/1y2dzf0q3fd1s88bnjnmkjzwc9af8ac8-inkscape-1.4.3-man
>   out -> /nix/store/2wxjxkxnyxy72sz4cb2p8l7b8kj5clvy-inkscape-1.4.3
> 
> “Run” an attribute from a channel that is broken
> 
> $ nix-shell -p nix-run # or skip if already installed
> $ nix-run channel:nixpkgs-unstable -A inkscape
> 
> (org.inkscape.Inkscape:3881094): Gtk-CRITICAL **: 13:03:41.665: invalid accelerator string ''
> 
> (org.inkscape.Inkscape:3881094): Gtk-CRITICAL **: 13:03:41.665: gtk_application_accels_get_actions_for_accel: assertion 'accel_key.key != 0' failed
> 
> (org.inkscape.Inkscape:3881094): Gtk-WARNING **: 13:03:41.666: Unable to parse accelerator '': ignored request to install 1 accelerators
> 
> Best part is none of this requires experimental features.

Outside the build, both inkskape and xournal are taken from the cache
