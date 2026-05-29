From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/displayManager: replace ad-hoc type // { check } overrides
Date: Fri, 29 May 2026 22:17:50 +0000
Message-ID: <525738.rc3327167693@nixpkgs.nixlore.dev>
In-Reply-To: <525738.patch.e26bb57b735d@nixpkgs.nixlore.dev>
References: <525738@nixpkgs.nixlore.dev> <525738.patch.e26bb57b735d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525738#discussion_r3327167693
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
> @@ -101,16 +101,7 @@ in
>        };
>  
>        defaultSession = lib.mkOption {
> -        type = lib.types.nullOr lib.types.str // {
> -          description = "session name";
> -          check =
> -            d:
> -            lib.assertMsg (d != null -> (lib.types.str.check d && lib.elem d cfg.sessionData.sessionNames)) ''

Reference to `cfg` could be an argument for making this an assertion. Its not a pure property about the value.
