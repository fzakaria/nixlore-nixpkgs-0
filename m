From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: Fix passthru.updateScripts of NGI-maintained derivations
Date: Sat, 20 Sep 2025 21:28:35 +0000
Message-ID: <444745.rc2365838023@nixpkgs.nixlore.dev>
In-Reply-To: <444745.rc2365813017@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev> <444745.rc2365813017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745#discussion_r2365838023
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobase/package.nix b/pkgs/by-name/au/autobase/package.nix
> @@ -27,7 +33,60 @@ buildNpmPackage (finalAttrs: {
> [...]
> +
> +        if [ "$oldversion" == "$newversion" ]; then
> +          echo "No new version."
> +          exit 0
> +        fi
> +
> +        # For NPM to behave nice
> +        HOME="$(mktemp -d)"

`updateScript`s don't run as a derivation with a strong sandbox or phases or anything AFAIU. They're kinda just executables that get invoked with some special environment variables set, and within your writable copy of Nixpkgs, with full network access. I doubt that adding hook derivations works… Could maybe try to `source` the underlying script file, and then run `writableTmpDirAsHome`, but *is that really much better than a quick `mktemp -d`,,,*
