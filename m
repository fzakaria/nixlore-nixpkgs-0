From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Initial Categories implementation
Date: Sat, 28 Nov 2026 17:23:03 +0000
Message-ID: <559645.rc4728088830@nixpkgs.nixlore.dev>
In-Reply-To: <559645.rc4437714753@nixpkgs.nixlore.dev>
References: <559645@nixpkgs.nixlore.dev> <559645.rc4437714753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559645#discussion_r4728088830
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crosswords/package.nix b/pkgs/by-name/cr/crosswords/package.nix
> @@ -68,5 +68,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      implementedIn.c
> +      interface.x11
> +      role.program
> +      scope.application
> +      uitoolkit.gtk
> +      use.editing
> +      use.gameplaying
> +      worksWith.file

> If a simple package like a crossword game already has **9** entries, I do not want to know what those softwares that do everything and kitchen sink have.

Why is this number relevant? I tried to be extra careful to include everything relevant here, but the categorisation team would probably find a different balance.
 
> To add some nitty gritty details:
> 
>     * use.gameplaying is implied by game tbh

There are also gaming libraries, frameworks, mod managers, game managers, and probably other game-related packages. Being able to distinguish them will certainly be useful for game developers and players, at least.

>     * workWith.file is very generic, almost everything that is not a library works with files in some way

Being able to distinguish between packages which deal with arbitrary files seems like a useful distinction. I assume something like that is the reason the Debian project has this category.
 
>     * scope.application and role.program are incredibly common, too, I would imagine they fit like 50% or more of the packages

Excellent, that means it'll be that much easier to distinguish between packages.

>     * x11 is deprecated, almost everything now uses xwayland or wayland

:shrug: This was the name of the tag in Debian; it would be easy to change it to something else if we want to make it more accurate.
 
>     * What do we get out if we know a program uses x11, gkt and c? Also C is used for bridging between ecosystems a lot

Someone who regularly works with those technologies would probably be interested, if they want to take up maintainership of packages. Knowing whether a package uses GTK in particular would probably be useful to the GNOME maintainer group.

> As you can see, this has an extreme bikes heeding potential.

We don't see much bikeshedding in the package description, so why would this be very different?

> Should we rather not track if things are just a game or just a library?

Both of those are useful, but we need to start somewhere. I don't know how long Debian tags have existed ([since 1997 if the website is correct](https://packages.debian.org/about/debtags)), and I'm pretty sure they've spent a lot of time coming up with reasonable categories. We have an advantage over them in that Nixpkgs is uniquely flexible, so we can rename and restructure facets and categories if needed.

> I think the idea I saw recently to read appstream metadata has more potential, more usage also for programs and is easier for us to maintain as we just install the upstream information like we do with dekstop files.

This information should live in Nixpkgs, so we don't have to build thousands of different metadata fetchers for all our packages, and keep re-fetching them on the regular.

> Oh yeah, why do we not use desktop files to get desktop application information and expose them eg, in the search?

That would be great. It would also only cover a fraction of our packages. The categorisation team has _already_ discussed doing this, and several other things, to easily collect a lot of categories.
