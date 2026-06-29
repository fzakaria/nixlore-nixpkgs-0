From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildFishPlugin: allow `finalAttrs` pattern
Date: Mon, 29 Jun 2026 12:33:56 +0000
Message-ID: <536604.rc3491709737@nixpkgs.nixlore.dev>
In-Reply-To: <536604.rc3491639694@nixpkgs.nixlore.dev>
References: <536604@nixpkgs.nixlore.dev> <536604.rc3491639694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536604#discussion_r3491709737
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/build-fish-plugin.nix b/pkgs/shells/fish/plugins/build-fish-plugin.nix
> @@ -4,83 +4,78 @@
> [...]
>      "checkFunctionDirs"
>    ];
> -in
> +  extendDrvArgs =
> +    finalAttrs:
> +    attrs@{
> +      pname,
> +      version,

Is this required? The changed plugins built successfully on my machine tho.
