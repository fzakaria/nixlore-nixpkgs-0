From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fex: update to qt6, make qt optional
Date: Sun, 10 Aug 2025 04:50:48 +0000
Message-ID: <432411.rc2265112869@nixpkgs.nixlore.dev>
In-Reply-To: <432411.rc2265107441@nixpkgs.nixlore.dev>
References: <432411@nixpkgs.nixlore.dev> <432411.rc2265107441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432411#discussion_r2265112869
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -53,44 +54,50 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
> [...]
> +      qtdeclarative
> +    ]
> +    # Compatibility with Qt5
> +    ++ lib.optionals (qtPackages ? qtquickcontrols) [
> +      qtquickcontrols
> +      qtquickcontrols2
> +    ]
> +  );

But since `qt5` is being dropped anyway it doesn't matter. I wanted to keep `qt5` as an option for compatibility, but since it's not allowed I'll remove it.
