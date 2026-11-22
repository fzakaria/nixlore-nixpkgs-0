From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alloy: add checkConfig option
Date: Sun, 22 Nov 2026 13:42:10 +0000
Message-ID: <591247.rc4658341047@nixpkgs.nixlore.dev>
In-Reply-To: <591247.patch.bf033066fef3@nixpkgs.nixlore.dev>
References: <591247@nixpkgs.nixlore.dev> <591247.patch.bf033066fef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591247#discussion_r4658341047
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/alloy.nix b/nixos/modules/services/monitoring/alloy.nix
> @@ -6,6 +6,46 @@
> [...]
> +
> +  checkedConfig =
> +    pkgs.runCommand "alloy-config-checked"
> +      {
> +        nativeBuildInputs = [ cfg.package ];
> +      }
> +      ''
> +        alloy validate ${checkSource}

what happens if this is actually null?
