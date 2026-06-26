From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: fix regressions after interface change
Date: Fri, 26 Jun 2026 12:59:49 +0000
Message-ID: <480872.rc3481524935@nixpkgs.nixlore.dev>
In-Reply-To: <480872.rc3471868858@nixpkgs.nixlore.dev>
References: <480872@nixpkgs.nixlore.dev> <480872.rc3471868858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480872#discussion_r3481524935
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -26,7 +28,25 @@ let
> [...]
> +      key: value:
> +      # concat lists for options that should result in space-separated values
> +      if
> +        elem key [
> +          "DNS"
> +          "Domains"
> +          "FallbackDNS"
> +        ]

Ouch, that is correct.
