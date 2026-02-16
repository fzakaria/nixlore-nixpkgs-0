From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-post-build-hook-queue: init at 1.1.0
Date: Mon, 16 Feb 2026 05:40:56 +0000
Message-ID: <490792.rc2810752308@nixpkgs.nixlore.dev>
In-Reply-To: <490792.patch.02801b0c3aa6@nixpkgs.nixlore.dev>
References: <490792@nixpkgs.nixlore.dev> <490792.patch.02801b0c3aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490792#discussion_r2810752308
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/nix-post-build-hook-queue.nix b/nixos/modules/services/development/nix-post-build-hook-queue.nix
> @@ -0,0 +1,196 @@
> [...]
> +      trusted-users = [ cfg.user ];
> +      post-build-hook = "${pkgs.nix-post-build-hook-queue}/bin/post-build-hook";
> +    };
> +
> +    systemd.services.nix-post-build-hook-queue = {
> +      after = lib.optionals (cfg.uploadTo != null) [ "network.target" ];
> +      description = "nix-post-build-hook-queue";
> +      path = [ cfg.package ] ++ lib.optionals (cfg.uploadTo != null) [ pkgs.openssh ];

```suggestion
      path = [ config.nix.package ] ++ lib.optionals (cfg.uploadTo != null) [ pkgs.openssh ];
```
