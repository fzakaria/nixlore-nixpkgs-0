From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.12.14 -> 1.12.18
Date: Thu, 07 May 2026 14:42:27 +0000
Message-ID: <517294.rc3202289991@nixpkgs.nixlore.dev>
In-Reply-To: <517294.rc3195434235@nixpkgs.nixlore.dev>
References: <517294@nixpkgs.nixlore.dev> <517294.rc3195434235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517294#discussion_r3202289991
X-GitHub-Login: teutat3s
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

Funny, `1.12.18-rc.0` builds fine again without this `preBuild`...
