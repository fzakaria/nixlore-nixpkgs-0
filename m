From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zero-cache: init
Date: Mon, 18 Aug 2025 02:33:16 +0000
Message-ID: <433873.rc2281170252@nixpkgs.nixlore.dev>
In-Reply-To: <433873.patch.23e807a074d6@nixpkgs.nixlore.dev>
References: <433873@nixpkgs.nixlore.dev> <433873.patch.23e807a074d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433873#discussion_r2281170252
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/zero-cache.nix b/nixos/modules/services/databases/zero-cache.nix
> @@ -0,0 +1,81 @@
> [...]
> +      "sqlite_omit_load_extension"
> +    ];
> +
> +    subPackages = [ "cmd/litestream" ];
> +  };
> +
> +  zero-cache = pkgs.stdenv.mkDerivation rec {
> +    name = "zero-cache";

```suggestion
    pname = "zero-cache";
    version = "0.23.2025081401";
```
Packages in Nixpkgs require both a `pname` and a `version`, except in very specific circumstances, but this isn't one of them.
