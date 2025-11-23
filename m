From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] victorialogs: 1.36.1 -> 1.38.0
Date: Sun, 23 Nov 2025 13:19:39 +0000
Message-ID: <457078.rc2554073290@nixpkgs.nixlore.dev>
In-Reply-To: <457078.rc2553618277@nixpkgs.nixlore.dev>
References: <457078@nixpkgs.nixlore.dev> <457078.rc2553618277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457078#discussion_r2554073290
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/victorialogs/package.nix b/pkgs/by-name/vi/victorialogs/package.nix
> @@ -34,11 +34,9 @@ buildGoModule (finalAttrs: {
>  
>    postPatch = ''
>      # Allow older go versions
> -    substituteInPlace go.mod \
> -      --replace-fail "go 1.25.2" "go ${finalAttrs.passthru.go.version}"
> +    sed -i go.mod -e 's/^go .*/go ${finalAttrs.passthru.go.version}/'

Changed it to just relax/strip the patch version like asked for
