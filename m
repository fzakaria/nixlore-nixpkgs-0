From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xquartz: Fix (nontrusted) X forwarding and crashloop
Date: Wed, 17 Jun 2026 06:06:43 +0000
Message-ID: <532397.rc3425936508@nixpkgs.nixlore.dev>
In-Reply-To: <532397.patch.e53453bc1bb2@nixpkgs.nixlore.dev>
References: <532397@nixpkgs.nixlore.dev> <532397.patch.e53453bc1bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532397#discussion_r3425936508
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
> @@ -263,8 +265,8 @@ stdenv.mkDerivation {
>  
>      substituteInPlace $out/etc/X11/xinit/xinitrc \
>        --replace ${xinit} $out \
> -      --replace xmodmap ${xmodmap}/bin/xmodmap \
> -      --replace xrdb ${xrdb}/bin/xrdb
> +      --replace '"xmodmap"' ${xmodmap}/bin/xmodmap \
> +      --replace '"xrdb"' ${xrdb}/bin/xrdb

```suggestion
      --replace-fail '"xrdb"' ${xrdb}/bin/xrdb
```
