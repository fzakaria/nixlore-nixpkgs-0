From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/userborn: introduce config.services.userborn.static mode
Date: Mon, 19 Jan 2026 08:10:39 +0000
Message-ID: <465906.rc2703681493@nixpkgs.nixlore.dev>
In-Reply-To: <465906.rc2702572171@nixpkgs.nixlore.dev>
References: <465906@nixpkgs.nixlore.dev> <465906.rc2702572171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465906#discussion_r2703681493
X-GitHub-Login: Mic92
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

if we want to keep semantic, I suppose it would be something like:

```
buildPackage = lib.mkPackageOption pkgs.buildPackages "userborn" { };
```

for the static case. This is a bit less convenient having to override two packages, but I don't think people often do this for userborn.
