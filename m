From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: allow long-running backups
Date: Wed, 22 Jul 2026 01:51:52 +0000
Message-ID: <544398.rc3626857203@nixpkgs.nixlore.dev>
In-Reply-To: <544398.patch.2005019f6bc7@nixpkgs.nixlore.dev>
References: <544398@nixpkgs.nixlore.dev> <544398.patch.2005019f6bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544398#discussion_r3626857203
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -166,6 +166,8 @@ let
>        serviceConfig = {
>          User = cfg.user;
>          Group = cfg.group;
> +        # Allow the job to run as long as it needs to.
> +        Type = "oneshot";

According to https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#Type= the only difference between oneshot and the default simple is when follow-up units are started. I don't see how that's relevant for borgbackup.
