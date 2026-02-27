From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.rebar3WithPlugins: fix globalPlugins handling
Date: Fri, 27 Feb 2026 22:33:02 +0000
Message-ID: <495003.rc2866496926@nixpkgs.nixlore.dev>
In-Reply-To: <495003.patch.f2d95b531c77@nixpkgs.nixlore.dev>
References: <495003@nixpkgs.nixlore.dev> <495003.patch.f2d95b531c77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495003#discussion_r2866496926
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -32,7 +32,7 @@ We provide a version of Rebar3, under `rebar3`. We also provide a helper to fetc
>  
>  We also provide a version on Rebar3 with plugins included, under `rebar3WithPlugins`. This package is a function which takes two arguments: `plugins`, a list of nix derivations to include as plugins (loaded only when specified in `rebar.config`), and `globalPlugins`, which should always be loaded by rebar3. Example: `rebar3WithPlugins { globalPlugins = [beamPackages.pc]; }`.
>  
> -When adding a new plugin it is important that the `packageName` attribute is the same as the atom used by rebar3 to refer to the plugin.
> +When adding a new plugin it is important that the `name` attribute is the same as the atom used by rebar3 to refer to the plugin.

This may seem confusing since it's `pname` below, but if you look at `buildRebar3` you'll see `pname = name` while `name` is overridden with more information.
