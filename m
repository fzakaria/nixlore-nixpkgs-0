From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: do not ask for a host shell where there is none
Date: Sat, 15 Aug 2026 20:30:40 +0000
Message-ID: <553075.rc3790203986@nixpkgs.nixlore.dev>
In-Reply-To: <553075.rc3790143493@nixpkgs.nixlore.dev>
References: <553075@nixpkgs.nixlore.dev> <553075.rc3790143493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553075#discussion_r3790203986
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
> @@ -105,8 +105,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +          [[ "$f" == scripts/wcurl ]] || patchShebangs "$f"
> +        done
> +      ''
> +    else
> +      ''
> +        patchShebangs scripts
> +      ''
> +  );

oh good idea!
