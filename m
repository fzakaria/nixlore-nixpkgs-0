From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: filter out nspawn tests on darwin
Date: Fri, 21 Aug 2026 13:48:02 +0000
Message-ID: <553474.rc3830718118@nixpkgs.nixlore.dev>
In-Reply-To: <553474.patch.abaaf7dfe336@nixpkgs.nixlore.dev>
References: <553474@nixpkgs.nixlore.dev> <553474.patch.abaaf7dfe336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553474#discussion_r3830718118
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/meta.nix b/nixos/lib/testing/meta.nix
> @@ -71,7 +76,7 @@ in
>              };
>              platforms = mkOption {
>                type = types.listOf types.raw;
> -              default = lib.platforms.linux ++ lib.platforms.darwin;
> +              default = lib.platforms.linux ++ lib.optionals (config.containers == { }) lib.platforms.darwin;

I guess it'd make sense to use a defaultText here given the default value now has a conditional.
