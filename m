From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Mon, 27 Jul 2026 14:24:24 +0000
Message-ID: <545903.rc3658081930@nixpkgs.nixlore.dev>
In-Reply-To: <545903.rc3653006601@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.rc3653006601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3658081930
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -914,27 +914,37 @@ stdenv.mkDerivation {
> [...]
>  The [community bot `r-ryantm`](https://nix-community.org/update-bot/), periodically tries to update all packages in Nixpkgs.
>  `r-ryantm` runs the program [`nixpkgs-update`](https://nix-community.github.io/nixpkgs-update/) to find new versions of packages.
> -In most cases, `nixpkgs-update` will be capable of finding new versions and perform the update with out any special instructions.
> -Putting a `passthru.updateScript` attribute sets an explicit update procedure for `nixpkgs-update`, but this is not required for most cases.
> -To learn more about the default update procedures, read their [FAQ for Nixpkgs maintainers](https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/).
> +`nixpkgs-update` has limited capabilities of finding new versions for a package, and updating the Nix files accordingly (see their [FAQ](https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/)).
> +However, putting a `passthru.updateScript` attribute sets an explicit update procedure for `nixpkgs-update`.
> +Fortunately, the program [`nix-update`](https://github.com/Mic92/nix-update) is much more versatile in the process of finding new versions and updating the Nix files correctly.

>  We did agree that nix-update is more versatile at least  ... and finding new versions in the sources. 

No, I do not agree with that.  That's actually what my [previous comment][1] means.

[1]: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3653006601

> I don't want to go into a full comparison with all the details of the advantages and disadvantages of nixpkgs-update v.s nix-update

We do not have to do a comparison at all, I think.  It is enough to just point out that sometimes a `passthru.updateScript` is necessary and when you are not sure if it is necessary, always add one.

If you really want to add a comparison here, I suggest removing the part about finding new versions.
