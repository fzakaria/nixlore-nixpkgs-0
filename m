From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rssguard: 4.8.6 -> 5.2.5, modernize, add Darwin support
Date: Fri, 16 Oct 2026 18:22:16 +0000
Message-ID: <574680.rc4297942016@nixpkgs.nixlore.dev>
In-Reply-To: <574680.patch.755df5e21170@nixpkgs.nixlore.dev>
References: <574680@nixpkgs.nixlore.dev> <574680.patch.755df5e21170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574680#discussion_r4297942016
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
> @@ -2,62 +2,118 @@
> [...]
> +    wrapGAppsHook4
> +    writableTmpDirAsHomeHook
> +  ];
> +
>    buildInputs = [
> +    mpv-unwrapped
> +    qt6.qt5compat
>      qt6.qtbase

looks like we need [`qtimageformats`](https://github.com/martinrotter/rssguard/blob/5.2.5/resources/scripts/github-actions/build-linux-mac.sh#L81)
```suggestion
    qt6.qtbase
    qt6.qtimageformats
```
