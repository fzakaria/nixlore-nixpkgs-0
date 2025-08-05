From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsfg-vk{-ui}: init at 1.0.0
Date: Tue, 05 Aug 2025 01:42:09 +0000
Message-ID: <429715.rc2252912593@nixpkgs.nixlore.dev>
In-Reply-To: <429715.patch.1bb668b7eba1@nixpkgs.nixlore.dev>
References: <429715@nixpkgs.nixlore.dev> <429715.patch.1bb668b7eba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429715#discussion_r2252912593
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsfg-vk-ui/package.nix b/pkgs/by-name/ls/lsfg-vk-ui/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "PancakeTAS";
> +    repo = "lsfg-vk";
> +    tag = "v${version}";
> +    hash = "sha256-nIyVOil/gHC+5a+sH3vMlcqVhixjJaGWqXbyoh2Nqyw=";
> +  };
> +
> +  cargoHash = "sha256-hIQRS/egIDU5Vu/1KWHtpt4S26h+9GadVr+lBAG2LDg=";

Just a note:

Normally I'd ask for `src` & `version` to be inherited from the main `lsfg-vk` package.

But provided that this one needs `cargoHash` and the "main" package doesn't it's better to have a separate `src` definition to ensure that an auto updater doesn't just update the "main" package leaving `cargoHash` in the ui package out of sync.
