From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkFont: init builder (also migrate fonts as proof-of-concept)
Date: Thu, 29 Jan 2026 13:44:56 +0000
Message-ID: <483493.rc2741729440@nixpkgs.nixlore.dev>
In-Reply-To: <483493.patch.a553f0af7a83@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev> <483493.patch.a553f0af7a83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493#discussion_r2741729440
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkfont/default.nix b/pkgs/build-support/mkfont/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +          ${lib.optionalString installWebfonts ''
> +            find -iname '*.woff' -print0 | xargs -0 -r install -m644 -D -t $webfont/share/fonts/woff
> +            find -iname '*.woff2' -print0 | xargs -0 -r install -m644 -D -t $webfont/share/fonts/woff2
> +          ''}
> +
> +          runHook postInstall
> +        '';

perhaps its a good idea to default the platforms to all and override per need. 

```suggestion
        '';
        
        meta = {
          platforms = lib.platforms.all;
        }
        // args.meta;
```
