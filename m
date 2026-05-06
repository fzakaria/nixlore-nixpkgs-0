From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.12.14 -> 1.12.18
Date: Wed, 06 May 2026 12:35:33 +0000
Message-ID: <517294.rc3195434235@nixpkgs.nixlore.dev>
In-Reply-To: <517294.patch.41f0dc0b5c68@nixpkgs.nixlore.dev>
References: <517294@nixpkgs.nixlore.dev> <517294.patch.41f0dc0b5c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517294#discussion_r3195434235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-web-unwrapped/package.nix b/pkgs/by-name/el/element-web-unwrapped/package.nix
> @@ -48,6 +48,11 @@ stdenv.mkDerivation (finalAttrs: {
>      faketty
>    ];
>  
> +  preBuild = ''
> +    substituteInPlace packages/module-api/node_modules/.bin/vite \
> +      --replace-fail "/usr/bin/env node" "${nodejs}/bin/node"
> +  '';

Shouldn't this be done by patchShebangs?
