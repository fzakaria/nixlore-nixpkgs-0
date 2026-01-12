From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homebox: set TMPDIR to fix uploading attachments/images
Date: Mon, 12 Jan 2026 21:28:13 +0000
Message-ID: <479022.rc2683966569@nixpkgs.nixlore.dev>
In-Reply-To: <479022.patch.db9da66ee4a7@nixpkgs.nixlore.dev>
References: <479022@nixpkgs.nixlore.dev> <479022.patch.db9da66ee4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479022#discussion_r2683966569
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -117,6 +123,10 @@ in
>        requires = lib.optional cfg.database.createLocally "postgresql.target";
>        after = lib.optional cfg.database.createLocally "postgresql.target";
>        environment = lib.filterAttrs (_: v: v != null) cfg.settings;
> +      preStart = ''
> +        "${pkgs.coreutils}/bin/rm" -rf /var/lib/homebox/tmp

Nitpick: Are these double quotes needed?
