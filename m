From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: explain more accurately passthru.updateScript & r-ryantm
Date: Wed, 22 Jul 2026 12:10:30 +0000
Message-ID: <502056.rc3630066234@nixpkgs.nixlore.dev>
In-Reply-To: <502056.rc3625266954@nixpkgs.nixlore.dev>
References: <502056@nixpkgs.nixlore.dev> <502056.rc3625266954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502056#discussion_r3630066234
X-GitHub-Login: doronbehar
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

> BTW, actually, I do not think some `updateScript`s are "unnecessary" because maintainers can manually update their packages using those `updateScript`s.

You mean with `nix-shell maintainers/scripts/update.nix --argstr maintainer garbas`? Indeed that's not covered by the reasons to add an `updateScript`.

> Note that a simple `nix-update-script { }` without any args already can update packages that `nixpkgs-update` cannot, such as pnpm packages with `pnpmDeps`, php packages with `vendorHash`, maven packages with `mvnHash`, elixir packages with `mixFodDeps`, zig packages with `zigDeps` and more.

Really? It is not documented under `nixpkgs-update`'s docs right? Also there's no open issue for e.g pnpm:

https://github.com/nix-community/nixpkgs-update/issues?q=is%3Aissue%20state%3Aopen%20pnpm

Haven't checked the other types of packages.

In general we have a mess in our ecosystem regarding automatic updates - `nixpkgs-update` doesn't use `nix-update` routines (and they are build using different languages), and even `nix-init` shares some of that functionality (written in a language different from both `-update` programs.
