From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] chickenPackages_6: init at 6.0.0
Date: Mon, 31 Aug 2026 19:42:19 +0000
Message-ID: <552047.rc3897771663@nixpkgs.nixlore.dev>
In-Reply-To: <552047.patch.2311b62b342e@nixpkgs.nixlore.dev>
References: <552047@nixpkgs.nixlore.dev> <552047.patch.2311b62b342e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047#discussion_r3897771663
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/6/eggDerivation.nix b/pkgs/development/compilers/chicken/6/eggDerivation.nix
> @@ -0,0 +1,103 @@
> [...]
> +      mv "${pname}.egg-info.new" "$CHICKEN_INSTALL_REPOSITORY/${pname}.egg-info"
> +
> +      for f in $out/bin/*
> +      do
> +        wrapProgram $f \
> +          --prefix CHICKEN_REPOSITORY_PATH : "$out/lib/chicken/${toString chicken.binaryVersion}:$CHICKEN_REPOSITORY_PATH" \
> +          --prefix CHICKEN_INCLUDE_PATH : "$CHICKEN_INCLUDE_PATH:$out/share" \
> +          --prefix PATH : "$out/bin:${chicken}/bin:$CHICKEN_REPOSITORY_PATH"

```suggestion
          --prefix PATH : "$out/bin:${chicken}/bin"
```

I know you copied this from previous versions but AFAICT this has always been bogus (or at least has been since C5). Empirically verified to cause no harm with the `csm` egg.
