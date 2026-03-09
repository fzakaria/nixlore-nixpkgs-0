From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piped: refactor
Date: Mon, 09 Mar 2026 13:19:19 +0000
Message-ID: <457929.rc2905382044@nixpkgs.nixlore.dev>
In-Reply-To: <457929.rc2881364996@nixpkgs.nixlore.dev>
References: <457929@nixpkgs.nixlore.dev> <457929.rc2881364996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457929#discussion_r2905382044
X-GitHub-Login: qweered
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

Yes, same style used for all other packages
