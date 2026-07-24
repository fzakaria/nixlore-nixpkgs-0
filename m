From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modular-services: reload/restart on `configData` change
Date: Fri, 24 Jul 2026 17:15:55 +0000
Message-ID: <518717.rc3646999648@nixpkgs.nixlore.dev>
In-Reply-To: <518717.patch.f0d89fefb628@nixpkgs.nixlore.dev>
References: <518717@nixpkgs.nixlore.dev> <518717.patch.f0d89fefb628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518717#discussion_r3646999648
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
> @@ -47,15 +47,37 @@ let
> [...]
> -          imports = [ unitModule ];
> -        };
> -    }) service.systemd.${unitType}
> +    concatMapAttrs (
> +      unitName: unitModule:
> +      let
> +        sources = configDataSources service;
> +        extra = lib.optional (unitType == "services" && unitName == "" && sources != [ ]) (

An ability to opt out of this behavior on a per service basis would be good, as an escape hatch
