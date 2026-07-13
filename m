From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: use env var instead of %d
Date: Mon, 13 Jul 2026 09:04:13 +0000
Message-ID: <540984.rc3569339475@nixpkgs.nixlore.dev>
In-Reply-To: <540984.rc3569047685@nixpkgs.nixlore.dev>
References: <540984@nixpkgs.nixlore.dev> <540984.rc3569047685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540984#discussion_r3569339475
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -349,7 +351,7 @@ in
>      };
>  
>      extraConfigFiles = mkOption {
> -      type = types.listOf types.str;
> +      type = types.listOf types.path;

Fine by me, in my head it made sense to use path since it let me use pkgs.writeText and since you are supposed to pass paths to the option, but your reasoning makes sense. I reverted that change.
