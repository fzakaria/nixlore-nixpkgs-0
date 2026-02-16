From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-post-build-hook-queue: init at 1.1.0
Date: Mon, 16 Feb 2026 06:23:40 +0000
Message-ID: <490792.rc2810854876@nixpkgs.nixlore.dev>
In-Reply-To: <490792.rc2810760608@nixpkgs.nixlore.dev>
References: <490792@nixpkgs.nixlore.dev> <490792.rc2810760608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490792#discussion_r2810854876
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/nix-post-build-hook-queue.nix b/nixos/modules/services/development/nix-post-build-hook-queue.nix
> @@ -0,0 +1,196 @@
> [...]
> +        Type = "idle";
> +        KillSignal = "SIGINT";
> +        ExecStart = "${pkgs.nix-post-build-hook-queue}/bin/post-build-hook-queue";
> +
> +        # disable rate limiting
> +        StartLimitBurst = 0;
> +
> +        User = cfg.user;

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/databases/postgrest.nix#L258
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/mail/postsrsd.nix#L125
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/mail/stalwart.nix#L215

some examples i found from a quick search
