From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gtk{3,4}: get X11 out of the closure on Darwin
Date: Thu, 14 Aug 2025 21:06:27 +0000
Message-ID: <428426.rc2277723225@nixpkgs.nixlore.dev>
In-Reply-To: <428426.patch.c947a07f803f@nixpkgs.nixlore.dev>
References: <428426@nixpkgs.nixlore.dev> <428426.patch.c947a07f803f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428426#discussion_r2277723225
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -143,10 +142,9 @@ stdenv.mkDerivation (finalAttrs: {
>    #TODO: colord?
>  
>    propagatedBuildInputs = [
> -    at-spi2-atk
> -    atk
> -    cairo
> -    pango
> +    (at-spi2-core.override { inherit x11Support; })

> did you ever decide whether to split up `at-spi2-core` again? If it’s not happening at this point, maybe you want to do the alias migration mentioned in `all-packges.nix`.

It is still on the to-do list. It is just hard to do since the Meson project is [monolithic](https://gitlab.gnome.org/GNOME/at-spi2-core/-/merge_requests/78#note_1466622).

Modern projects [should not really use any of `at-spi2-core` libraries](https://gnome.pages.gitlab.gnome.org/at-spi2-core/devel-docs/architecture.html), e.g. GTK 4 or Odilia screen reader use the AT-SPI directly through D-Bus API. So on a future system, I would want to have package containing just the bus launcher + registry, and then have legacy packages containing `atk` for maintenance mode packages like GTK 3 or chromium.

`libatspi` might be combined with `atk` for simplicity. Though it would be preferable to separate it to allow ATK free systems using the accessibility tools 

But not sure if it is really worth it. I guess if we decide to keep `libatspi` combined with `atk`, we can just move everything to aliases because the daemon would not be a package dependency anyway.
