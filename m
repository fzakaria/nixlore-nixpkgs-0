From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmpdclient: fix cross compilation
Date: Sun, 27 Jul 2025 09:08:46 +0000
Message-ID: <428668.rc2233876228@nixpkgs.nixlore.dev>
In-Reply-To: <428668.patch.2ad3a9394075@nixpkgs.nixlore.dev>
References: <428668@nixpkgs.nixlore.dev> <428668.patch.2ad3a9394075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428668#discussion_r2233876228
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmpdclient/package.nix b/pkgs/by-name/li/libmpdclient/package.nix
> @@ -33,9 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
>      check
>    ];
>  
> -  mesonFlags = lib.optional finalAttrs.doCheck (lib.strings.mesonBool "test" true);
> +  mesonFlags = [ (lib.strings.mesonBool "test" finalAttrs.doCheck) ];

```suggestion
  mesonFlags = [ (lib.strings.mesonBool "test" finalAttrs.finalPackage.doCheck) ];
```

`finalAttrs.doCheck` is an anti-pattern currently, which causes the problem
