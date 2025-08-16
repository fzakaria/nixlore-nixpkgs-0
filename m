From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplemoji: init at 1.2.4
Date: Sat, 16 Aug 2025 23:10:16 +0000
Message-ID: <434311.rc2280639943@nixpkgs.nixlore.dev>
In-Reply-To: <434311.patch.f7770ed60948@nixpkgs.nixlore.dev>
References: <434311@nixpkgs.nixlore.dev> <434311.patch.f7770ed60948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434311#discussion_r2280639943
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplemoji/package.nix b/pkgs/by-name/si/simplemoji/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +      remove-references-to -t "$SKIA_SOURCE_DIR" \
> +        $out/bin/simplemoji
> +
> +      wrapProgram $out/bin/simplemoji \
> +        --prefix LD_LIBRARY_PATH : ${libPath}
> +    '';
> +
> +  disallowedReferences = [ finalAttrs.SKIA_SOURCE_DIR ];

```suggestion
  disallowedReferences = [ finalAttrs.env.SKIA_SOURCE_DIR ];
```
