From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: default to dynamic renewal days
Date: Tue, 03 Mar 2026 09:54:16 +0000
Message-ID: <479209.rc2877270908@nixpkgs.nixlore.dev>
In-Reply-To: <479209.rc2877153156@nixpkgs.nixlore.dev>
References: <479209@nixpkgs.nixlore.dev> <479209.rc2877153156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479209#discussion_r2877270908
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -523,20 +523,42 @@ let
> [...]
> +                  remaining_days=$((remaining_duration / 86400))
> +
> +                  [[ $remaining_days -gt ${toString data.validMinDays} ]]
> +                ''
> +              else
> +                ''
> +                  # Recreate --dynamic logic from lego
> +                  if (( total_duration < 8640000 )); then

Yes, but `8640000` seconds is 100 days, you should drop one `0`.
