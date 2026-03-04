From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blocky: allow socket db connection
Date: Wed, 04 Mar 2026 02:23:05 +0000
Message-ID: <492411.rc2881449334@nixpkgs.nixlore.dev>
In-Reply-To: <492411.patch.a142420c52fe@nixpkgs.nixlore.dev>
References: <492411@nixpkgs.nixlore.dev> <492411.patch.a142420c52fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492411#discussion_r2881449334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/blocky.nix b/nixos/modules/services/networking/blocky.nix
> @@ -64,10 +64,19 @@ in
> [...]
> +            "mysql"
> +            "postgresql"
> +            "timescale"
> +          ]) "AF_UNIX")
> +          ++ [
> +            "AF_INET"
> +            "AF_INET6"
> +          ];

IMO we could just remove the logic but now we have it.
