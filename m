From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli-extensions: use correct changelog link
Date: Sun, 03 May 2026 14:03:38 +0000
Message-ID: <514779.rc3178221382@nixpkgs.nixlore.dev>
In-Reply-To: <514779.patch.0c216eca9691@nixpkgs.nixlore.dev>
References: <514779@nixpkgs.nixlore.dev> <514779.patch.0c216eca9691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514779#discussion_r3178221382
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
> @@ -112,7 +114,39 @@ let
> [...]
> +        else
> +          null;
> +    in
> +    mkAzExtension (
> +      ext
> +      // { passthru.updateScript = [ ]; }
> +      // lib.optionalAttrs (changelog != null) { inherit changelog; }
> +    )

i really don't like this. I'd rather not have the changelog set at all than having to maintain it this way.
