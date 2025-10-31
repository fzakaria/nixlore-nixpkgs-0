From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/journald: migrate to rfc42-style config
Date: Fri, 31 Oct 2025 07:11:31 +0000
Message-ID: <455499.rc2480351743@nixpkgs.nixlore.dev>
In-Reply-To: <455499.patch.93111d719625@nixpkgs.nixlore.dev>
References: <455499@nixpkgs.nixlore.dev> <455499.patch.93111d719625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455499#discussion_r2480351743
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -103,22 +86,16 @@ in
> [...]
> -      '';
> -    };
>    };
>  
>    config = {
> +    warnings = lib.optional (cfg.extraConfig != "") ''
> +      `services.journald.extraConfig` is deprecated and will be removed in NixOS 26.05. Consider migrating to `services.journald.settings.Journal` instead.
> +    '';

This should probably indicate where the bad definition is. See here for how this was done for invalid options in systemd initrd: https://github.com/NixOS/nixpkgs/blob/353000dddc3072441e71f548ce0a359a6b79f63e/nixos/modules/system/boot/systemd/initrd.nix#L432-L459
