From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] various: manual CPE assignments
Date: Thu, 01 Oct 2026 10:29:28 +0000
Message-ID: <568700.rc4154393113@nixpkgs.nixlore.dev>
In-Reply-To: <568700.patch.c19de32f1fd1@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev> <568700.patch.c19de32f1fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700#discussion_r4154393113
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pango/package.nix b/pkgs/by-name/pa/pango/package.nix
> @@ -142,5 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optionals x11Support [
>        "pangoxft"
>      ];
> +
> +    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "pango" finalAttrs.version;

```suggestion
    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnome" finalAttrs.version;
```

`pango` as the vendor seems to be deprecated, see e.g. https://nvd.nist.gov/products/cpe/detail/2052a463-b1c2-4ea5-9f90-4d701e676eec.

(reviewing only pango, which I maintain)
