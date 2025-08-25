From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucide: init at 0.541.0
Date: Mon, 25 Aug 2025 13:49:27 +0000
Message-ID: <436766.rc2298166836@nixpkgs.nixlore.dev>
In-Reply-To: <436766.r3151549711@nixpkgs.nixlore.dev>
References: <436766@nixpkgs.nixlore.dev> <436766.r3151549711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436766#discussion_r2298166836
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/lucide/default.nix b/pkgs/data/fonts/lucide/default.nix
> @@ -0,0 +1,33 @@
> +{
> +  stdenvNoCC,
> +  lib,
> +  fetchurl,
> +}:
> +stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
Nit: `stdenv.mkDerivation` supports a new pattern for recursively accessing its own values. Switching to that pattern will avoid some [common pitfalls regarding recursive attribute sets](https://nix.dev/guides/best-practices#recursive-attribute-set-rec). You'll then be able to access this derivation's values by prefixing them with `finalAttrs`, like this:
```nix
{
  tag = "v${finalAttrs.version}"
}
```
Don't forget the closing parenthesis at the end of the file.
