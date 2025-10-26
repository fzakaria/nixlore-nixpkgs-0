From: "rszyma" <rszyma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pomatez: init at 1.9.0
Date: Sun, 26 Oct 2025 21:21:51 +0000
Message-ID: <455880.rc2464116453@nixpkgs.nixlore.dev>
In-Reply-To: <455880.rc2463913947@nixpkgs.nixlore.dev>
References: <455880@nixpkgs.nixlore.dev> <455880.rc2463913947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455880#discussion_r2464116453
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pomatez/package.nix b/pkgs/by-name/po/pomatez/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  nativeBuildInputs = [
> +    nodejs
> +    yarnConfigHook
> +    yarnBuildHook
> +    makeWrapper
> +  ];
> +
> +  # FIXME: These scripts unnecessarily build 2 systems at once (x86_64 and aarch64).

it's just a bit annoying, because we have to do a map `electronBuilderOutputDirBySystem` instead of a simple bash wildcard, similar to how other packages using electron do. Besides that there are no consequences of this.
