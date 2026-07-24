From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/services: expose portable service lib as `lib.services`
Date: Fri, 24 Jul 2026 23:21:40 +0000
Message-ID: <507052.rc3648687472@nixpkgs.nixlore.dev>
In-Reply-To: <507052.patch.37bc26ef2434@nixpkgs.nixlore.dev>
References: <507052@nixpkgs.nixlore.dev> <507052.patch.37bc26ef2434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507052#discussion_r3648687472
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
> @@ -61,9 +61,11 @@ let
>      ) service.services;
>  
>    modularServiceConfiguration = portable-lib.configure {
> -    serviceManagerPkgs = pkgs;
> +    baseModules = [
> +      (lib.modules.importApply ../../../../../lib/services/service.nix { inherit pkgs; })
> +    ];

@KiaraGrouwstra Do you know how you could do this in finix?
