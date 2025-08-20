From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: 1.123.0 -> 1.124.0
Date: Wed, 20 Aug 2025 13:51:41 +0000
Message-ID: <434803.rc2288245040@nixpkgs.nixlore.dev>
In-Reply-To: <434803.rc2286242737@nixpkgs.nixlore.dev>
References: <434803@nixpkgs.nixlore.dev> <434803.rc2286242737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434803#discussion_r2288245040
X-GitHub-Login: Shawn8901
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

On the last staging cycle we merged victoria-metrics/-logs bumps to staging-next. 
I have no hard opinions on that topic if we should merge to staging-next and drop this, or merge to master and drop it if the have the go bump, or keep it at all and update it with every tool chain bump from upstream.


My intention here was just to let people know that the tool chain bump is currently sitting on the current staging cycle and waits for regression fixes (on other topics)
