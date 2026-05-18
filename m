From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: build and bundle lrclib-solver
Date: Mon, 18 May 2026 17:17:49 +0000
Message-ID: <521432.rc3260742252@nixpkgs.nixlore.dev>
In-Reply-To: <521432.rc3260272186@nixpkgs.nixlore.dev>
References: <521432@nixpkgs.nixlore.dev> <521432.rc3260272186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521432#discussion_r3260742252
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
> @@ -45,19 +45,41 @@ let
> [...]
>  
> +  # Very simple bundled rust app.
> +  lrclib-solver = rustPlatform.buildRustPackage {
> +    pname = "lrclib-solver";
> +    inherit version;
> +    # Upstream includes this entire subdirectory in the `.gitignore` currently, so commiting this requires `git add -f`.
> +    # Manually edited paths to be correct for the below src.
> +    # Could also set src to the actual source root and work around in other ways, but this works.

I made #521640 to base this off of, ~~I'll use `fetchpatch2` (so that the bot version of the update PR can be merged when it shows up and this will still work).~~

`patches` seems annoying/difficult to use for this, I'll just make the update PR include the actual upstream lockfile commit, since it's just one more.
