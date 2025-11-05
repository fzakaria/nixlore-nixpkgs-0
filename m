From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Wed, 05 Nov 2025 11:32:53 +0000
Message-ID: <458083.rc2494081787@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2493205049@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2493205049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2494081787
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,262 @@
> [...]
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    # Linux: Install traditional layout
> +    TUXGUITAR_DIR=$(ls -d target/tuxguitar-* | head -n 1)
>      mkdir -p $out/bin
> -    cp -r dist lib share $out/
> -    cp tuxguitar.sh $out/bin/tuxguitar
> +    cp -r $TUXGUITAR_DIR/dist $out/

And what if we'll also add:

```bash
    ln -s $out/lib/tuxguitar/lib/* $out/lib
    ln -s $out/lib/tuxguitar/share $out
```

Note also that your original design missed the `lv2-client` folder in `$TUXGUITAR_DIR`.
