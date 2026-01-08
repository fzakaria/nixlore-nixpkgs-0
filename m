From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: improve switch inhibitors
Date: Thu, 08 Jan 2026 18:59:14 +0000
Message-ID: <477800.rc2673515580@nixpkgs.nixlore.dev>
In-Reply-To: <477800.rc2673485612@nixpkgs.nixlore.dev>
References: <477800@nixpkgs.nixlore.dev> <477800.rc2673485612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477800#discussion_r2673515580
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
> @@ -67,80 +67,86 @@
> [...]
> +              map(
> +                select(.key | in ($new)) |
> +                select(.value != $new.[.key]) |
> +                [ .key, ":", .value, "->", $new.[.key] ] | join(" ")
> +              ) |
> +              join("\n")
> +            ' \
> +          )"

No, that's why we use `--rawfile` and then have try-catch around the `fromjson` filter.
