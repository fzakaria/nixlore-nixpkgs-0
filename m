From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piped: refactor
Date: Wed, 04 Mar 2026 01:49:06 +0000
Message-ID: <457929.rc2881373450@nixpkgs.nixlore.dev>
In-Reply-To: <457929.rc2881364996@nixpkgs.nixlore.dev>
References: <457929@nixpkgs.nixlore.dev> <457929.rc2881364996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457929#discussion_r2881373450
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piped/package.nix b/pkgs/by-name/pi/piped/package.nix
> @@ -1,54 +1,62 @@
> [...]
> +    pnpmConfigHook
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    pnpm build
> +    runHook postBuild
> +  '';

Hey, should I really add empty lines here? What is the reason for this? And what about the similarily structured installPhase?
