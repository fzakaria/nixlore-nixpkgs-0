From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {libtransmission_3,transmission_3{,-gtk,-qt,_noSystemd},torrential}: drop
Date: Mon, 27 Oct 2025 07:29:06 +0000
Message-ID: <456060.rc2464662769@nixpkgs.nixlore.dev>
In-Reply-To: <456060.patch.0c3f4b7d67c6@nixpkgs.nixlore.dev>
References: <456060@nixpkgs.nixlore.dev> <456060.patch.0c3f4b7d67c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456060#discussion_r2464662769
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -223,8 +218,11 @@ in
> [...]
>        package = mkPackageOption pkgs "transmission" {
> -        default = "transmission_3";
> -        example = "pkgs.transmission_4";
> +        default =
> +          if lib.versionAtLeast config.system.stateVersion "25.11" then
> +            "transmission_4"
> +          else
> +            "transmission_3";

Nice!
