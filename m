From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: default to dynamic renewal days
Date: Mon, 09 Mar 2026 22:13:14 +0000
Message-ID: <479209.rc2908208303@nixpkgs.nixlore.dev>
In-Reply-To: <479209.patch.633ede5af6e0@nixpkgs.nixlore.dev>
References: <479209@nixpkgs.nixlore.dev> <479209.patch.633ede5af6e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479209#discussion_r2908208303
X-GitHub-Login: aionescu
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

Sorry that I keep nitpicking, but `//` is not a valid arithmetic operator in Bash (see [manual](https://www.gnu.org/software/bash/manual/html_node/Shell-Arithmetic.html)) and this line will fail when executed (same with the `// 3` line below).

I've had this patch applied to my configuration for about a week and never hit the code path that calls this function, but as far as I can tell it only runs on DNS/network failures, since `lego renew` normally returns 0 even when renewal isn't needed, right?

Do the `acme` tests include a case that simulates DNS failure?
