From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] katvan: init at 0.12.1
Date: Tue, 23 Jun 2026 15:17:27 +0000
Message-ID: <534314.rc3460849666@nixpkgs.nixlore.dev>
In-Reply-To: <534314.patch.ebe133d0c583@nixpkgs.nixlore.dev>
References: <534314@nixpkgs.nixlore.dev> <534314.patch.ebe133d0c583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534314#discussion_r3460849666
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/katvan/package.nix b/pkgs/by-name/ka/katvan/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    repo = "katvan";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-WyPiRj/5So/1vjAytnXoldwYMG++tuLl0B0v31BeJxY=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    name = "${finalAttrs.pname}-${finalAttrs.version}-cargo-deps";
> +    src = "${finalAttrs.src}/typstdriver/rust";

```suggestion
    inherit (finalAttrs) pname version src cargoRoot;
```
