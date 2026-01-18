From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/userborn: introduce config.services.userborn.static mode
Date: Sun, 18 Jan 2026 17:05:20 +0000
Message-ID: <465906.rc2702572171@nixpkgs.nixlore.dev>
In-Reply-To: <465906.patch.133f4cd7dad3@nixpkgs.nixlore.dev>
References: <465906@nixpkgs.nixlore.dev> <465906.patch.133f4cd7dad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465906#discussion_r2702572171
X-GitHub-Login: jmbaur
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

This will not work when cross-compiling, since `cfg.package` is likely not executable on the build platform
