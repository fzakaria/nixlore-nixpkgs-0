From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: explain more accurately passthru.updateScript & r-ryantm
Date: Wed, 22 Jul 2026 12:42:54 +0000
Message-ID: <502056.rc3630268378@nixpkgs.nixlore.dev>
In-Reply-To: <502056.rc3625266954@nixpkgs.nixlore.dev>
References: <502056@nixpkgs.nixlore.dev> <502056.rc3625266954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502056#discussion_r3630268378
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -906,10 +906,14 @@ stdenv.mkDerivation {
> [...]
>  [automatic-package-updates]: #automatic-package-updates
>  
> -Nixpkgs periodically tries to update all packages that have a `passthru.updateScript` attribute.
> +The [community bot `r-ryantm`](https://nix-community.org/update-bot/), periodically tries to update all packages in Nixpkgs.
> +`r-ryantm` runs the program [`nixpkgs-update`](https://nix-community.github.io/nixpkgs-update/) to find new versions of packages.
> +In most cases, `nixpkgs-update` will be capable of finding new versions and perform the update with out any special instructions.
> +Putting a `passthru.updateScript` attribute sets an explicit update procedure for `nixpkgs-update`, but this is not required for most cases.
> +To learn more about the default update procedures, read their [FAQ for Nixpkgs maintainers](https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/).

> You mean with `nix-shell maintainers/scripts/update.nix --argstr maintainer garbas`?

Yes.  And other ways to run `update.nix`, of course.

> Really? It is not documented under `nixpkgs-update`'s docs right?

I skimmed through `nixpkgs-update` source code before posting these comments and it seems to support updating rust, go and npm (not pnpm) packages.  `grep`ing pnpm and friends gives me nothing, so presumably it does not support them.

That being said, it is not hard to add support to `nixpkgs-update` for them.

> nixpkgs-update doesn't use nix-update routines

I do not see this as an issue since `nixpkgs-update` knows how to use `passthru.updateScript`.  This is a good design because `passthru.updateScript` is flexible and under package maintainers' control.

I do not know or want to know `nix-init` so I won't comment on it.
