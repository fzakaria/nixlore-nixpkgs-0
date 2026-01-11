From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homebox: set TMPDIR to fix uploading attachments/images
Date: Sun, 11 Jan 2026 16:12:48 +0000
Message-ID: <479022.rc2679815980@nixpkgs.nixlore.dev>
In-Reply-To: <479022.patch.db9da66ee4a7@nixpkgs.nixlore.dev>
References: <479022@nixpkgs.nixlore.dev> <479022.patch.db9da66ee4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479022#discussion_r2679815980
X-GitHub-Login: PatrickDaG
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

I'm not sure why homebox needs to access `$HOME`. It seems to create a `.cache/goimports` directory and I'm yet to figure out why. I think we should rather get homebox to not do that instead of setting `$HOME`.
