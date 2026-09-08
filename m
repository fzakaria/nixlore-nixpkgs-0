From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Tue, 08 Sep 2026 03:07:45 +0000
Message-ID: <552662.rc3953963274@nixpkgs.nixlore.dev>
In-Reply-To: <552662.rc3940323148@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev> <552662.rc3940323148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#discussion_r3953963274
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -125,34 +129,61 @@ tryHashedMirrors() {
> [...]
> +
> +        # Allow command-line override by setting NIX_MIRRORS_$site.
> +        # This is a string we should split, not an array,
> +        # so we don't need arrName here.
> +        varName="NIX_MIRRORS_${site}"
> +        if test -n "${!varName}"; then
> +            IFS=' ' read -r -a mirrorUrls <<< "${!varName}"
> +        fi

> I don't really see why we need to be super strict on deviations of the standard usage: if people are setting NIX_MIRRORS_${site} via overrideAttrs (arbitrary ones are not put into impureEnvVars so even simple command line use is guarded), I would kind of just assume they know what they are doing. They could also overrideAttrs the complete mirrorsListFile (right?) and append to the original or provide a completely new one and then anything is fair game.

I was worried about variables injected via hooks.

To be honest, I haven't looked into $stdenv/setup.sh throughly and determine if the `builder` -> `realBuilder` layer would source the hooks.
If there isn't any, we can be certain that all the concerened variables comes from Nix attributes without extra guards.
