From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picoshare: init at 1.5.1
Date: Sat, 20 Dec 2025 13:58:38 +0000
Message-ID: <472616.rc2637129267@nixpkgs.nixlore.dev>
In-Reply-To: <472616.rc2637124961@nixpkgs.nixlore.dev>
References: <472616@nixpkgs.nixlore.dev> <472616.rc2637124961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472616#discussion_r2637129267
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picoshare/package.nix b/pkgs/by-name/pi/picoshare/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ldflags = [
> +    # make sure build time is always set to 0 to make the build reproducible
> +    "-X github.com/mtlynch/picoshare/v2/build.unixTime=0"
> +    # the app displays the version in the "system > information" menu
> +    "-X github.com/mtlynch/picoshare/v2/build.Version=${finalAttrs.version}"
> +  ];
> +
> +  buildInputs = lib.optional litestreamSupport litestream;

yep, weird that it didn't catch it when I tested with `litestreamSupport = true` :thinking:
