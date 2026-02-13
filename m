From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/power-management: add bootCommands and pre-shutdown hooks
Date: Fri, 13 Feb 2026 21:55:36 +0000
Message-ID: <447426.rc2806269541@nixpkgs.nixlore.dev>
In-Reply-To: <447426.rc2806220725@nixpkgs.nixlore.dev>
References: <447426@nixpkgs.nixlore.dev> <447426.rc2806220725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447426#discussion_r2806269541
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -70,31 +85,57 @@ in
> [...]
> -      script = ''
> -        /run/current-system/systemd/bin/systemctl try-restart --no-block post-resume.target
> -        ${cfg.resumeCommands}
> -        ${cfg.powerUpCommands}
> -      '';
> -      serviceConfig.Type = "oneshot";
> +      # Service executed after resuming from suspend/hibernate
> +      post-resume = {

Ignore me here. I don't think the existing code is correct, but I'm also not sure how all this interacts with `post-resume.target`.
