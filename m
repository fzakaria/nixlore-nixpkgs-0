From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svix-cli: 0.21.1 -> 2.8.0
Date: Wed, 04 Nov 2026 05:48:25 +0000
Message-ID: <577757.rc4464087500@nixpkgs.nixlore.dev>
In-Reply-To: <577757.patch.e763202294d5@nixpkgs.nixlore.dev>
References: <577757@nixpkgs.nixlore.dev> <577757.patch.e763202294d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577757#discussion_r4464087500
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svix-cli/package.nix b/pkgs/by-name/sv/svix-cli/package.nix
> @@ -1,47 +1,41 @@
> [...]
> -      hash = "sha256-OwiyBZ3IZGkvo6zEZY1+XYFrqT+RseqTJ5xwCl3LtVg=";
> -    })
> -  ];
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit src sourceRoot;
> +    name = "${pname}-${version}";
> +    hash = "sha256-hDRHsKMAs/5+giGJZcbgeHY2gnA8NoZZKFCcbHmz++4=";
> +  };

```suggestion
  cargoHash = "sha256-hDRHsKMAs/5+giGJZcbgeHY2gnA8NoZZKFCcbHmz++4=";
```
`buildRustPackage` already does the setup work for us, so we just need to set `cargoHash`.

https://github.com/NixOS/nixpkgs/blob/31e42a378942f2fc1988b2114c0c727ed18761b1/pkgs/build-support/rust/build-rust-package/default.nix#L96-L125
