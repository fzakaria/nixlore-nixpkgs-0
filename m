From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Thu, 15 Jan 2026 03:52:34 +0000
Message-ID: <473267.rc2692907186@nixpkgs.nixlore.dev>
In-Reply-To: <473267.patch.dd173a4c8f3b@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev> <473267.patch.dd173a4c8f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#discussion_r2692907186
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
> @@ -139,17 +143,47 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  + (
> +    if (clientLibOnly == true) then
> +      ''
> +        rm -rf "$out/share/steamvr-monado/resources/*"
> +      ''
> +    else
> +      ""
> +  );

```suggestion
```
