From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homebox: set TMPDIR to fix uploading attachments/images
Date: Sun, 11 Jan 2026 21:01:46 +0000
Message-ID: <479022.rc2680275335@nixpkgs.nixlore.dev>
In-Reply-To: <479022.rc2679815980@nixpkgs.nixlore.dev>
References: <479022@nixpkgs.nixlore.dev> <479022.rc2679815980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479022#discussion_r2680275335
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -116,10 +116,20 @@ in
> [...]
>        requires = lib.optional cfg.database.createLocally "postgresql.target";
>        after = lib.optional cfg.database.createLocally "postgresql.target";
> -      environment = lib.filterAttrs (_: v: v != null) cfg.settings;
> +      environment = {
> +        # Fix this startup issue:
> +        #
> +        #   failed to create modcache index dir: mkdir /var/empty/.cache: read-only file system
> +        HOME = "/var/lib/homebox";

I spent a little time yesterday looking into this, but for now I was also not able to track down where exactly this comes from. However, I might be missing something here, but from what I see this does not have any bearing on the service except from logging the message at startup, right?
