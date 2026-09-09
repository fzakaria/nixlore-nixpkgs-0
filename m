From: "hrenard" <hrenard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Wed, 09 Sep 2026 15:26:52 +0000
Message-ID: <552984.rc3970177369@nixpkgs.nixlore.dev>
In-Reply-To: <552984.rc3938806841@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.rc3938806841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3970177369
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

I forgot about the umask.

Having a shared group between all apps of the media stack seems to be the easiest way. I personnaly have one user/group for jellyfin + arr.
Do you feel it's too strict ? How are you managing that for the rest of your stack ?
