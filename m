From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/power-management: add bootCommands and pre-shutdown hooks
Date: Sun, 22 Feb 2026 21:10:01 +0000
Message-ID: <447426.rc2838512022@nixpkgs.nixlore.dev>
In-Reply-To: <447426.patch.59aab770201b@nixpkgs.nixlore.dev>
References: <447426@nixpkgs.nixlore.dev> <447426.patch.59aab770201b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447426#discussion_r2838512022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -83,42 +98,59 @@ in
> [...]
> -        RemainAfterExit = true;
> +      # Service executed after resuming from suspend/hibernate
> +      post-resume = {
> +        description = "Post-Resume Actions";
> +        # Pulled in by post-resume.service above
> +        after = [ "sleep.target" ];
> +        script = ''
> +          /run/current-system/systemd/bin/systemctl try-restart --no-block post-resume.target

Don't we restart ourself here in an endless loop?
