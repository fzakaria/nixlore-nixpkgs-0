From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: default to dynamic renewal days
Date: Tue, 10 Mar 2026 20:40:19 +0000
Message-ID: <479209.rc2914349783@nixpkgs.nixlore.dev>
In-Reply-To: <479209.rc2908208303@nixpkgs.nixlore.dev>
References: <479209@nixpkgs.nixlore.dev> <479209.rc2908208303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479209#discussion_r2914349783
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -523,20 +523,42 @@ let
> [...]
> +                  [[ $remaining_days -gt ${toString data.validMinDays} ]]
> +                ''
> +              else
> +                ''
> +                  # Recreate --dynamic logic from lego
> +                  if (( total_duration < 864000 )); then
> +                    # 1/2 for shortlived certificates with total lifetime < 10 days
> +                    threshold=$(( total_duration // 2))

Wow, sorry. Good catch. I was probably thinking of integer division in other languages, but bash division does that by default.
