From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 18.24.8 -> 18.25.1
Date: Fri, 27 Nov 2026 13:11:59 +0000
Message-ID: <594086.rc4719803330@nixpkgs.nixlore.dev>
In-Reply-To: <594086.patch.bd19f13dd5c9@nixpkgs.nixlore.dev>
References: <594086@nixpkgs.nixlore.dev> <594086.patch.bd19f13dd5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594086#discussion_r4719803330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -103,6 +107,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "--skip=operator_creates_resets_and_deletes_a_user"
>      # timing-dependent: fails when the index reload is too fast to measure
>      "--skip=end_history_is_not_starved_by_an_index_reload"
> +    # the shim runs with PATH=/usr/bin:/bin, where the sandbox has no sleep
> +    "--skip=a_shim_that_hangs_is_killed_with_its_children"

I don't think that is the point, we could patch that but sleep usually means it is racy
