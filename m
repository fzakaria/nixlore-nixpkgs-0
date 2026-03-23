From: "juuyokka" <juuyokka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscgoesbrrr: init at 2.1.20
Date: Mon, 23 Mar 2026 02:46:12 +0000
Message-ID: <501153.rc2972573655@nixpkgs.nixlore.dev>
In-Reply-To: <501153.rc2971685313@nixpkgs.nixlore.dev>
References: <501153@nixpkgs.nixlore.dev> <501153.rc2971685313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501153#discussion_r2972573655
X-GitHub-Login: juuyokka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscgoesbrrr/package.nix b/pkgs/by-name/os/oscgoesbrrr/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  nodejs_24,
> +  pnpmConfigHook,
> +  pnpm_10,
> +  electron_40,
> +
> +  nodejs ? nodejs_24,
> +  pnpm ? pnpm_10.override { nodejs = nodejs; },
> +  electron ? electron_40,

I see. What would you propose to fix this? I suppose you could override it in `all-packages.nix` but the [README](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md) in `pkgs/by-name` advises against that (they use libbar as an example).

> This would hide important information about this package from its interface. The fact that the package requires a certain version of `libbar` to work should not be hidden in a separate place. It is preferable to use `libbar_2` as an argument name instead.
