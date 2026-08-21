From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/papra: Improve module definition; Harden systemd service
Date: Fri, 21 Aug 2026 18:04:17 +0000
Message-ID: <550771.rc3832545025@nixpkgs.nixlore.dev>
In-Reply-To: <550771.patch.993da1330864@nixpkgs.nixlore.dev>
References: <550771@nixpkgs.nixlore.dev> <550771.patch.993da1330864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550771#discussion_r3832545025
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/papra.nix b/nixos/modules/services/web-apps/papra.nix
> @@ -8,14 +8,27 @@ let
> [...]
> -    DATABASE_URL = "file:/var/lib/papra/db.sqlite";
> -    DOCUMENT_STORAGE_FILESYSTEM_ROOT = "/var/lib/papra/local-documents";
> -  };
> +
> +  writablePaths = lib.unique [
> +    cfg.environment.DOCUMENT_STORAGE_FILESYSTEM_ROOT
> +    cfg.environment.INGESTION_FOLDER_ROOT_PATH
> +  ];

This probably doesn't need to be a let binding, code will be easier to read if you move it down where it's used. Less scrolling up and down.
