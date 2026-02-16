From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-post-build-hook-queue: init at 1.1.0
Date: Mon, 16 Feb 2026 06:01:25 +0000
Message-ID: <490792.rc2810802686@nixpkgs.nixlore.dev>
In-Reply-To: <490792.rc2810760608@nixpkgs.nixlore.dev>
References: <490792@nixpkgs.nixlore.dev> <490792.rc2810760608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490792#discussion_r2810802686
X-GitHub-Login: newAM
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

To allow passing secrets as files belonging to this user.
