From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: explain more accurately passthru.updateScript & r-ryantm
Date: Thu, 23 Jul 2026 12:29:51 +0000
Message-ID: <502056.rc3638070382@nixpkgs.nixlore.dev>
In-Reply-To: <502056.rc3625378872@nixpkgs.nixlore.dev>
References: <502056@nixpkgs.nixlore.dev> <502056.rc3625378872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502056#discussion_r3638070382
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -919,9 +923,10 @@ Nixpkgs periodically tries to update all packages that have a `passthru.updateSc
>  > }
>  > ```
>  >
> -> For simple packages, this is often enough, and will ensure that the package is updated automatically by [`nixpkgs-update`](https://github.com/nix-community/nixpkgs-update) when a new version is released.
> -> The [update bot](https://nix-community.org/update-bot) runs periodically to attempt to automatically update packages, and will run `passthru.updateScript` if set.
> -> While not strictly necessary if the project is listed on [Repology](https://repology.org), using `nix-update-script` allows the package to update via many more sources (e.g. GitHub releases).
> +> `nix-update` is a little bit more flexible than `nixpkgs-update` in performing updates, so it can be useful for cases such as:

> I think this starts to getting a bit offtopic. 😅
> 
> In the context of this doc:
>   * `passthru.updateScript` is run by `update.nix` or `nixpkgs-update`
>   * `nix-update` is used as a `passthru.updateScript`

All I'm saying is that the term flexibility doesn't describe well the advantage of `nix-update` over `nixpkgs-update` for a single package source, because both can use the `updateScript`. The parameter that would describe this advantage better is versatility - as you noticed and explained `nix-update` updates packages more accurately since it handles `pnpmDeps` & `zigDeps` etc.
