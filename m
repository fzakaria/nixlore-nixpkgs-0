From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkFont: init builder (also migrate fonts as proof-of-concept)
Date: Mon, 26 Jan 2026 06:30:02 +0000
Message-ID: <483493.rc2726474362@nixpkgs.nixlore.dev>
In-Reply-To: <483493.patch.a553f0af7a83@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev> <483493.patch.a553f0af7a83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493#discussion_r2726474362
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkfont/default.nix b/pkgs/build-support/mkfont/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      sourceRoot = args.sourceRoot or lib.optionalString (noUnpackFonts || lib.hasAttr "srcs" args) ".";
> +
> +      unpackCmd = args.unpackCmd or lib.optionalString noUnpackFonts ''
> +        filename="$(basename "$(stripHash "$curSrc")")"
> +        cp "$curSrc" "./$filename"
> +      '';
> +
> +      outputs = args.outputs or [ "out" ] ++ lib.optional installWebfonts "webfont";

```suggestion
      outputs = args.outputs or [ "out" ] ++ lib.optionals installWebfonts [ "webfont" ];
```
Nit: while using lib.optional is technically valid, I think it's a good idea to be explicit and use lib.optionals.
