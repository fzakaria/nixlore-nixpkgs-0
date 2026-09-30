From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numix-solarized-gtk-theme: reinit at 20230408
Date: Wed, 30 Sep 2026 12:21:16 +0000
Message-ID: <568405.rc4144489326@nixpkgs.nixlore.dev>
In-Reply-To: <568405.patch.a4bd8c6adc69@nixpkgs.nixlore.dev>
References: <568405@nixpkgs.nixlore.dev> <568405.patch.a4bd8c6adc69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568405#discussion_r4144489326
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numix-solarized-gtk-theme/package.nix b/pkgs/by-name/nu/numix-solarized-gtk-theme/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +      --replace-fail '$(DESTDIR)'/usr $out
> +
> +    # The GTK2 theme needs gtk-engine-murrine, which is no longer packaged.
> +    substituteInPlace scripts/utils.sh \
> +      --replace-fail 'assets gtk-2.0 metacity-1' 'assets metacity-1'
> +  '';
> +
> +  dontBuild = true;

Consider adding


```suggestion
  dontConfigure = true;
  dontBuild = true;
```

if it's correct
