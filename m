From: "fred-drake" <fred-drake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] traceway-cli: init at 1.8.14
Date: Sun, 07 Jun 2026 17:06:44 +0000
Message-ID: <528966.rc3369748199@nixpkgs.nixlore.dev>
In-Reply-To: <528966.rc3369516986@nixpkgs.nixlore.dev>
References: <528966@nixpkgs.nixlore.dev> <528966.rc3369516986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528966#discussion_r3369748199
X-GitHub-Login: fred-drake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traceway/package.nix b/pkgs/by-name/tr/traceway/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    # cli/ train so the version regex never resolves to a backend release.
> +    extraArgs = [ "--version-regex=cli/v([0-9.]+)" ];
> +  };
> +
> +  meta = {
> +    description = "Command-line client for the Traceway observability platform";
> +    homepage = "https://github.com/tracewayapp/traceway";
> +    changelog = "https://github.com/tracewayapp/traceway/releases/tag/cli/v${finalAttrs.version}";

Done, with one tweak: `finalAttrs.src.tag` already evaluates to `cli/v1.7.33`, so `cli/${finalAttrs.src.tag}` would render `.../releases/tag/cli/cli/v1.7.33` (doubled `cli/`). Used `${finalAttrs.src.tag}` directly, which resolves to `.../releases/tag/cli/v1.7.33`.
