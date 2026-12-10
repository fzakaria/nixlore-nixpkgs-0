From: "hello-smile6" <hello-smile6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfpm: fix reproducibility
Date: Thu, 10 Dec 2026 23:46:20 +0000
Message-ID: <600270.rc4880997259@nixpkgs.nixlore.dev>
In-Reply-To: <600270.rc4871127859@nixpkgs.nixlore.dev>
References: <600270@nixpkgs.nixlore.dev> <600270.rc4871127859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600270#discussion_r4880997259
X-GitHub-Login: hello-smile6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nfpm/package.nix b/pkgs/by-name/nf/nfpm/package.nix
> @@ -18,7 +18,14 @@ buildGoModule (finalAttrs: {
> [...]
> +  vendorHash = "sha256-U0G/P+1+cY3GEUXr+LoXQRSv6vVrAH/xE0oOI5GMsCU=";
> +
> +  overrideModAttrs = {
> +    postBuild = ''
> +      substituteInPlace vendor/github.com/muesli/mango/mango.go \
> +        --replace-fail "time.Now()" "time.Date(1970, 1, 1, 0, 0, 0, 0, time.UTC)"
> +    '';
> +  };

I believe that I have addressed that issue.
