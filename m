From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modular-services: reload/restart on `configData` change
Date: Fri, 21 Aug 2026 15:56:09 +0000
Message-ID: <518717.rc3831712928@nixpkgs.nixlore.dev>
In-Reply-To: <518717.patch.f0d89fefb628@nixpkgs.nixlore.dev>
References: <518717@nixpkgs.nixlore.dev> <518717.patch.f0d89fefb628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518717#discussion_r3831712928
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/config-data.nix b/lib/services/config-data.nix
> @@ -43,5 +43,17 @@ in
>  
>        type = types.lazyAttrsOf (types.submodule (importApply ./config-data-item.nix pkgs));
>      };
> +
> +    applyConfigDataChanges = mkOption {
> +      type = types.bool;
> +      default = true;

FIXME switch to opt-in
