From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildFishPlugin: allow `finalAttrs` pattern
Date: Mon, 29 Jun 2026 14:04:37 +0000
Message-ID: <536604.rc3492279076@nixpkgs.nixlore.dev>
In-Reply-To: <536604.rc3491639694@nixpkgs.nixlore.dev>
References: <536604@nixpkgs.nixlore.dev> <536604.rc3491639694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536604#discussion_r3492279076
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

> The question is, do you want to require a `src` attribute or not?

I think leaving it non-required should be just fine, the install script should have enough safeguard mechanism. Plus, I dont see any issue in letting people build a plugin without a `src` if they want.
