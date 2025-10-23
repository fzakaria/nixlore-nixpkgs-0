From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixbit: init at 0.1.5, nixos/nixbit: init module
Date: Thu, 23 Oct 2025 10:03:28 +0000
Message-ID: <454801.rc2454591586@nixpkgs.nixlore.dev>
In-Reply-To: <454801.patch.61d3a758fc7c@nixpkgs.nixlore.dev>
References: <454801@nixpkgs.nixlore.dev> <454801.patch.61d3a758fc7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454801#discussion_r2454591586
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nixbit.nix b/nixos/modules/programs/nixbit.nix
> @@ -0,0 +1,53 @@
> [...]
> +          else
> +            "";
> +      in
> +      ''
> +        ${repoSection}
> +        [Autostart]
> +        Force = ${if cfg.forceAutostart then "true" else "false"}
> +      '';

This is more my own opinion than anything else, but I personally would put these both in a parent `environment` block instead of having them separate.
