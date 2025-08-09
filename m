From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Sat, 09 Aug 2025 13:02:53 +0000
Message-ID: <428670.rc2264700946@nixpkgs.nixlore.dev>
In-Reply-To: <428670.r3102950335@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.r3102950335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2264700946
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-workforce-840-series/package.nix b/pkgs/by-name/ep/epson-workforce-840-series/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +let
> +  srcdirs = {
> +    filter = "epson-inkjet-printer-filter-1.0.0";
> +    driver = "epson-inkjet-printer-workforce-840-series-1.0.0";
> +  };
> +in
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
Nit: `stdenv.mkDerivation` supports a new pattern for recursively accessing its own values. Switching to that pattern will avoid some [common pitfalls regarding recursive attribute sets](https://nix.dev/guides/best-practices#recursive-attribute-set-rec). You'll then be able to access this derivation's values by prefixing them with `finalAttrs`, like this:
```nix
{
  tag = "v${finalAttrs.version}"
}
```
Don't forget the closing parenthesis at the end of the file.
