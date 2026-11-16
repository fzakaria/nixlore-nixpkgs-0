From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: use `bun install --offline`
Date: Mon, 16 Nov 2026 21:09:16 +0000
Message-ID: <589032.rc4591596839@nixpkgs.nixlore.dev>
In-Reply-To: <589032.patch.c3b6c92ddc04@nixpkgs.nixlore.dev>
References: <589032@nixpkgs.nixlore.dev> <589032.patch.c3b6c92ddc04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589032#discussion_r4591596839
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -115,7 +88,10 @@ stdenv.mkDerivation (finalAttrs: {
>          --replace-fail 'import { format } from "prettier"' 'const format = (s: string) => JSON.stringify(JSON.parse(s), null, 2)'
>      '';
>  
> -  node_modules = node_modules finalAttrs;
> +  bunDeps = fetchBunDeps {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-LMSMjdd4nCPEgR+NqFPD3kRjVKjhg0G+a8Zldtmi1dE=";
> +  };

Bun deps's bun-cache.tar's layout is
```
<bun-cache.tar>/
├── foo@1.2.3@@@1/
├── bar@4.5.6@@@1/
└── @scope/
    └── baz@2.0.0@@@1/
```
