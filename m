From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Fri, 11 Sep 2026 21:20:27 +0000
Message-ID: <552984.rc3993485517@nixpkgs.nixlore.dev>
In-Reply-To: <552984.rc3938806841@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.rc3938806841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3993485517
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
> @@ -0,0 +1,177 @@
> [...]
> +
> +      confinement.enable = true;
> +    };
> +
> +    systemd.tmpfiles.settings."10-aurral" = lib.mkIf (cfg.environment ? DOWNLOAD_FOLDER) {
> +      ${cfg.environment.DOWNLOAD_FOLDER}.d = {
> +        inherit (cfg) user group;
> +        mode = "0770";

I think what you have here should be enough: users can override the group if they have a common one to reuse, or they can add consuming services to the default aurral group.
