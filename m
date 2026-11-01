From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Initial Categories implementation
Date: Sun, 01 Nov 2026 22:58:00 +0000
Message-ID: <559645.rc4437714753@nixpkgs.nixlore.dev>
In-Reply-To: <559645.patch.e5a300c918ca@nixpkgs.nixlore.dev>
References: <559645@nixpkgs.nixlore.dev> <559645.patch.e5a300c918ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559645#discussion_r4437714753
X-GitHub-Login: SuperSandro2000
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

If a simple package like a crossword game already has **9** entries, I do not want to know what those softwares that do everything and kitchen sink have.

To add some nitty gritty details:
- use.gameplaying is implied by game tbh
- workWith.file is very generic, almost everything that is not a library works with files in some way
- scope.application and role.program are incredibly common, too, I would imagine they fit like 50% or more of the packages
- x11 is deprecated, almost everything now uses xwayland or wayland
- What do we get out if we know a program uses x11, gkt and c? Also C is used for bridging between ecosystems a lot

As you can see, this has an extreme bikes heeding potential.

Should we rather not track if things are just a game or just a library?

I think the idea I saw recently to read appstream metadata has more potential, more usage also for programs and is easier for us to maintain as we just install the upstream information like we do with dekstop files.

Oh yeah, why do we not use desktop files to get desktop application information and expose them eg, in the search?

I am not advising to merge this PR as is.

PS: There is a reason I never touch Jira at work...
