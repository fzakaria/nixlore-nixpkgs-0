From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] resholve: fix finalAttrs compatibility
Date: Tue, 12 May 2026 13:36:15 +0000
Message-ID: <518513.rc3226812909@nixpkgs.nixlore.dev>
In-Reply-To: <518513.rc3225234685@nixpkgs.nixlore.dev>
References: <518513@nixpkgs.nixlore.dev> <518513.rc3225234685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518513#discussion_r3226812909
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
> @@ -219,54 +219,61 @@ rec {
> [...]
> +        };
> +      };
> +    transformDrv =
> +      unresholved:
>        stdenv.mkDerivation {
>          src = unresholved;
> -        inherit version pname;
> +        inherit (unresholved.passthru) pname;

Thanks. Almost did it this way at first but then over-thought it trying to avoid the extra string operation :)
