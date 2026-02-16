From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-post-build-hook-queue: init at 1.1.0
Date: Mon, 16 Feb 2026 06:02:36 +0000
Message-ID: <490792.rc2810805358@nixpkgs.nixlore.dev>
In-Reply-To: <490792.rc2810721332@nixpkgs.nixlore.dev>
References: <490792@nixpkgs.nixlore.dev> <490792.rc2810721332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490792#discussion_r2810805358
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/nix-post-build-hook-queue.nix b/nixos/modules/services/development/nix-post-build-hook-queue.nix
> @@ -0,0 +1,196 @@
> [...]
> +    };
> +
> +    users = {
> +      users."${cfg.user}" = {
> +        inherit (cfg) group;
> +        description = "Nix post-build user";
> +        isSystemUser = true;
> +        shell = pkgs.bashInteractive;

note that this entire user and group setup might be unnecessary if DynamicUser=true works
