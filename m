From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piped: refactor
Date: Wed, 17 Jun 2026 18:10:17 +0000
Message-ID: <457929.rc3430469657@nixpkgs.nixlore.dev>
In-Reply-To: <457929.rc3430023686@nixpkgs.nixlore.dev>
References: <457929@nixpkgs.nixlore.dev> <457929.rc3430023686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457929#discussion_r3430469657
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piped/package.nix b/pkgs/by-name/pi/piped/package.nix
> @@ -1,54 +1,65 @@
> [...]
> +    pnpm_10
> +    pnpmConfigHook
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    pnpm build

Do you mean `pnpmBuildScript = "build";`?
This results into: "no Makefile or custom buildPhase, doing nothing"
