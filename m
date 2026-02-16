From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-post-build-hook-queue: init at 1.1.0
Date: Mon, 16 Feb 2026 06:06:49 +0000
Message-ID: <490792.rc2810816360@nixpkgs.nixlore.dev>
In-Reply-To: <490792.rc2810721332@nixpkgs.nixlore.dev>
References: <490792@nixpkgs.nixlore.dev> <490792.rc2810721332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490792#discussion_r2810816360
X-GitHub-Login: newAM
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

The shell set to `nologin` caused failures when uploading over SSH: https://github.com/newAM/nix-post-build-hook-queue/commit/f74c0966cd781afced377bb5e5b1e63f5e88aed5
