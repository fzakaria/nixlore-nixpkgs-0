From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: fix error when sendmail is not configured and zed is enabled
Date: Fri, 19 Dec 2025 02:14:36 +0000
Message-ID: <472235.rc2633322960@nixpkgs.nixlore.dev>
In-Reply-To: <472235.patch.91731180346c@nixpkgs.nixlore.dev>
References: <472235@nixpkgs.nixlore.dev> <472235.patch.91731180346c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472235#discussion_r2633322960
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -819,7 +819,7 @@ in
>        };
>  
>        services.zfs.zed.settings = {
> -        ZED_EMAIL_PROG = lib.mkIf cfgZED.enableMail (
> +        ZED_EMAIL_PROG = lib.mkIf (cfgZED.enableMail && config.services.mail.sendmailSetuidWrapper.enable) (

This should be an assertion instead, otherwise we silently ignore `enableMail = true`. Especially as the default value for `enableMail` is already `config.services.mail.sendmailSetuidWrapper.enable != null`. Possibly also that default should additionally check against `.enable` (either that or the `enable` is not necessary here…either way the default and assertion should match).

I’m also curious what your config was.
