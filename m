From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: do not ask for a host shell where there is none
Date: Sat, 15 Aug 2026 19:57:25 +0000
Message-ID: <553075.rc3790143493@nixpkgs.nixlore.dev>
In-Reply-To: <553075.patch.30cf6b6a9aac@nixpkgs.nixlore.dev>
References: <553075@nixpkgs.nixlore.dev> <553075.patch.30cf6b6a9aac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553075#discussion_r3790143493
X-GitHub-Login: roberth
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

Could we pick the flag `--host` vs `--build` based on the file name?
