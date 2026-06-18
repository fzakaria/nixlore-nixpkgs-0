From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] v2ray-rules-dat: use finalAttrs; modernize; 202606122311 -> 202606172318
Date: Thu, 18 Jun 2026 13:14:00 +0000
Message-ID: <532885.rc3436035849@nixpkgs.nixlore.dev>
In-Reply-To: <532885.rc3436014908@nixpkgs.nixlore.dev>
References: <532885@nixpkgs.nixlore.dev> <532885.rc3436014908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532885#discussion_r3436035849
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/v2/v2ray-rules-dat/package.nix b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
> @@ -1,37 +1,47 @@
> [...]
>    __structuredAttrs = true;
>    strictDeps = true;
>    dontUnpack = true;
>  
> +  srcs = [
> +    finalAttrs.passthru.geoipDat
> +    finalAttrs.passthru.geositeDat
> +  ];

Yes, we can. `srcs` is used here to make the intent clearer, but we can also just set `src = null`.
