From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: explain more accurately passthru.updateScript & r-ryantm
Date: Tue, 21 Jul 2026 19:52:18 +0000
Message-ID: <502056.rc3625266954@nixpkgs.nixlore.dev>
In-Reply-To: <502056.patch.235a7310bacd@nixpkgs.nixlore.dev>
References: <502056@nixpkgs.nixlore.dev> <502056.patch.235a7310bacd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502056#discussion_r3625266954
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

Sorry, late to the party.

The wording here, such as "most cases", and the linked nixpkgs-update FAQ are very vague.  It is not clear if an `updateScript` is needed for a specific package.

The vague working also encourages not adding an `updateScript`, which is bad if an `updateScript` is actually needed.  A never updated package is much worse than an "unnecessary" `updateScript`.  BTW, actually, I do not think some `updateScript`s are "unnecessary" because maintainers can manually update their packages using those `updateScript`s.

Note that a simple `nix-update-script { }` without any args already can update packages that `nixpkgs-update` cannot, such as pnpm packages with `pnpmDeps`, php packages with `vendorHash`, maven packages with `mvnHash`, elixir packages with `mixFodDeps`, zig packages with `zigDeps` and more.
