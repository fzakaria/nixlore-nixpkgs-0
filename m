From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchurl: builder.sh: handle `urls` as a Bash array
Date: Thu, 18 Dec 2025 01:37:57 +0000
Message-ID: <471851.rc2629184878@nixpkgs.nixlore.dev>
In-Reply-To: <471851.patch.1e5ca4eadb86@nixpkgs.nixlore.dev>
References: <471851@nixpkgs.nixlore.dev> <471851.patch.1e5ca4eadb86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471851#discussion_r2629184878
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -35,6 +35,22 @@ let
> [...]
> +  resolveUrl =
> +    url:
> +    let
> +      mirrorSplit = lib.match "mirror://([[:alpha:]]+)/(.+)" url;
> +      mirrorName = lib.head mirrorSplit;
> +      mirrorList =
> +        if lib.hasAttr mirrorName mirrors then
> +          mirrors."${mirrorName}"

Sorry to nitpick; personally I find it clearer to use nix operators over functions (when available) and to avoid unnecessary quotes:


```suggestion
        if mirrors ? ${mirrorName} then
          mirrors.${mirrorName}
```

But up to you.
