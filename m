From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Mon, 01 Sep 2025 15:05:41 +0000
Message-ID: <435249.rc2314190980@nixpkgs.nixlore.dev>
In-Reply-To: <435249.rc2314176499@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev> <435249.rc2314176499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#discussion_r2314190980
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
> @@ -139,15 +116,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      name = "meson-tests";
> +      repo = "meson-tests";
> +      owner = "muon-build";
> +      rev = "db92588773a24f67cda2f331b945825ca3a63fa7";
> +      hash = "sha256-z4Fc1lr/m2MwIwhXJwoFWpzeNg+udzMxuw5Q/zVvpSM=";
> +    };
> +  };
> +  passthru.updateScript = callPackage ./update.nix { };

`srcs` would be a list, so I would need to use indices to select the source I want in the update script: https://github.com/nekowinston/nixpkgs/blob/49e2204645a00f5e112bce58bfc94e6490afcb63/pkgs/by-name/mu/muon/update.nix#L25
Having it as an attribute set in passthru allowed for easier access, and I've found some prior art doing the same in nixpkgs: https://github.com/NixOS/nixpkgs/blob/58b0870c75b8535992838d30e02853c67e848cb6/pkgs/by-name/ya/yazi-unwrapped/package.nix#L13
