From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] resholve: fix finalAttrs compatibility
Date: Mon, 11 May 2026 21:23:44 +0000
Message-ID: <518513.rc3222237161@nixpkgs.nixlore.dev>
In-Reply-To: <518513.patch.ff93bc42b0d5@nixpkgs.nixlore.dev>
References: <518513@nixpkgs.nixlore.dev> <518513.patch.ff93bc42b0d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518513#discussion_r3222237161
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bats/package.nix b/pkgs/by-name/ba/bats/package.nix
> @@ -153,7 +153,7 @@ resholve.mkDerivation rec {
>            --suffix BATS_LIB_PATH : "$out/share/bats"
>        '';
>  
> -      inherit meta;
> +      inherit (finalAttrs) meta;

`inherit meta` could bring the wrong `meta.position` into the resulting derivation. See issue #488794
- #488794

```suggestion
      meta = removeAttrs finalAttrs.meta [ "position" ];
```
