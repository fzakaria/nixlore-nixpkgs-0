From: "hrenard" <hrenard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Sun, 06 Sep 2026 13:55:04 +0000
Message-ID: <552984.rc3944149741@nixpkgs.nixlore.dev>
In-Reply-To: <552984.rc3938806841@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.rc3938806841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3944149741
X-GitHub-Login: hrenard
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

I added public read permission. But I think ultimately it's the responsibility of the admin to understand and choose how to manage user/group permission between apps.

On the topic of adding `downloadDir`, I hesitated doing that, but it can easily be overridden through the UI. So, I believe it's not worth putting more complexity in the nix module. (It's already more complex than I intended.)
