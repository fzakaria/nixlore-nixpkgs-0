From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: fix passthru override
Date: Mon, 08 Sep 2025 05:19:14 +0000
Message-ID: <440938.rc2329159119@nixpkgs.nixlore.dev>
In-Reply-To: <440938.patch.268fce0c7422@nixpkgs.nixlore.dev>
References: <440938@nixpkgs.nixlore.dev> <440938.patch.268fce0c7422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440938#discussion_r2329159119
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/wrapper.nix b/pkgs/applications/graphics/tesseract/wrapper.nix
> @@ -58,34 +58,44 @@ let
> [...]
> -    (if enableLanguages == [ ] then tesseractBase else tesseractWithData) // passthru // test;
> +    (if enableLanguages == [ ] then tesseractBase else tesseractWithData).overrideAttrs
> +      (old: {
> +        passthru =
> +          (old.passthru or { })
> +          // (
> +            passthru
> +            // (lib.optionalAttrs (enableLanguages == null) {

```suggestion
            // lib.optionalAttrs (enableLanguages == null) {
```
