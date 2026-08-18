From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/papra: Improve module definition; Harden systemd service
Date: Tue, 18 Aug 2026 13:09:51 +0000
Message-ID: <550771.rc3804332054@nixpkgs.nixlore.dev>
In-Reply-To: <550771.patch.993da1330864@nixpkgs.nixlore.dev>
References: <550771@nixpkgs.nixlore.dev> <550771.patch.993da1330864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550771#discussion_r3804332054
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/papra.nix b/nixos/modules/services/web-apps/papra.nix
> @@ -76,6 +154,18 @@ in
> [...]
> +    systemd.tmpfiles.settings."10-papra" = {
> +      "${cfg.environment.DOCUMENT_STORAGE_FILESYSTEM_ROOT}".d = {
> +        mode = "0700";
> +        inherit (cfg) user group;
> +      };
> +
> +      "${cfg.environment.INGESTION_FOLDER_ROOT_PATH}".d = {
> +        mode = "0770";

This has group RW, because other users need to be able to write to this directory.
