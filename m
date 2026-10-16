From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rssguard: 4.8.6 -> 5.2.5, modernize, add Darwin support
Date: Fri, 16 Oct 2026 18:48:49 +0000
Message-ID: <574680.rc4298168478@nixpkgs.nixlore.dev>
In-Reply-To: <574680.patch.755df5e21170@nixpkgs.nixlore.dev>
References: <574680@nixpkgs.nixlore.dev> <574680.patch.755df5e21170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574680#discussion_r4298168478
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
> @@ -2,62 +2,118 @@
> [...]
> 
> +  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    wrapQtApp $out/Applications/rssguard.app/Contents/MacOS/rssguard
> +    mkdir -p $out/bin
> +    ln -s $out/Applications/rssguard.app/Contents/MacOS/{rssguard,rssguard-article-extractor} $out/bin/
> +  '';
> +
> +  doInstallCheck = true;

Tests pass on darwin and linux so we should likely run them so that we know when they don't anymore.

```suggestion
  doCheck = true;
  doInstallCheck = true;
```
