From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: 1.123.0 -> 1.124.0
Date: Wed, 20 Aug 2025 10:07:18 +0000
Message-ID: <434803.rc2287670135@nixpkgs.nixlore.dev>
In-Reply-To: <434803.rc2286242737@nixpkgs.nixlore.dev>
References: <434803@nixpkgs.nixlore.dev> <434803.rc2286242737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434803#discussion_r2287670135
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
> @@ -51,6 +51,10 @@ buildGoModule (finalAttrs: {
>      # This appears to be some kind of test server for development purposes only.
>      rm -f app/vmui/packages/vmui/web/{go.mod,main.go}
>  
> +    # Allow older go versions
> +    substituteInPlace go.mod \
> +      --replace-fail "go 1.24.6" "go ${finalAttrs.passthru.go.version}"

Should we wait for that then and update this PR once -next is merged? Otherwise this will fail to build after the -next merge.
