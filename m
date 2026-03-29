From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add motd files and directories options
Date: Sun, 29 Mar 2026 22:01:41 +0000
Message-ID: <501536.rc3006833592@nixpkgs.nixlore.dev>
In-Reply-To: <501536.patch.53542d39336d@nixpkgs.nixlore.dev>
References: <501536@nixpkgs.nixlore.dev> <501536.patch.53542d39336d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501536#discussion_r3006833592
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1461,11 +1501,12 @@ let
>                }
>                {
>                  name = "motd";
> -                enable = cfg.showMotd && (config.users.motd != "" || config.users.motdFile != null);
> +                enable = cfg.motd.enable;

What is the reason for making the default behavior `motd=/etc/motd motd_dir=/etc/motd.d`? While it's technically possible to disable the MOTD rule, it isn't _practical_ with how `security.pam` currently works. So, currently, leaving `users.motd` empty (the default) is the main way to disable `pam_motd`. It would be nice to retain that default unless there is a good reason to change it.
