From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkFont: init builder (also migrate fonts as proof-of-concept)
Date: Mon, 26 Jan 2026 03:52:37 +0000
Message-ID: <483493.rc2726278191@nixpkgs.nixlore.dev>
In-Reply-To: <483493.patch.a553f0af7a83@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev> <483493.patch.a553f0af7a83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493#discussion_r2726278191
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkfont/default.nix b/pkgs/build-support/mkfont/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    }:
> +    {
> +      dontFixup = !lib.hasAttr "fixupPhase" finalAttrs;
> +      sourceRoot = lib.optionalString (noUnpackFonts || lib.hasAttr "srcs" finalAttrs) ".";
> +      unpackCmd = lib.optionalString noUnpackFonts ''
> +        filename="$(basename "$(stripHash "$curSrc")")"
> +        cp "$curSrc" "./$filename"
> +      '';

Allows the user to set the unpackCmd if they want. 
```suggestion
      unpackCmd = args.unpackCmd or lib.optionalString noUnpackFonts ''
        filename="$(basename "$(stripHash "$curSrc")")"
        cp "$curSrc" "./$filename"
      '';
```
