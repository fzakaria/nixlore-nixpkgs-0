From: "valpackett" <valpackett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/userborn: introduce config.services.userborn.static mode
Date: Sun, 18 Jan 2026 22:58:24 +0000
Message-ID: <465906.rc2702795240@nixpkgs.nixlore.dev>
In-Reply-To: <465906.rc2702572171@nixpkgs.nixlore.dev>
References: <465906@nixpkgs.nixlore.dev> <465906.rc2702572171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465906#discussion_r2702795240
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -35,6 +35,9 @@ let
>    };
>  
>    userbornConfigJson = pkgs.writeText "userborn.json" (builtins.toJSON userbornConfig);
> +  userbornStaticFiles =
> +    pkgs.runCommand "static-userborn" { }
> +      "mkdir -p $out; ${lib.getExe cfg.package} ${userbornConfigJson} $out";

Should there be an overridable `hostPackage` that defaults to `lib.mkPackageOption hostPkgs "userborn" { }` ? (instead of `pkgs`)
