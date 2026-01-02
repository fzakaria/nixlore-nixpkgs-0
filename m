From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: fix error when sendmail is not configured and zed is enabled
Date: Fri, 02 Jan 2026 22:11:27 +0000
Message-ID: <472235.rc2658468997@nixpkgs.nixlore.dev>
In-Reply-To: <472235.rc2633322960@nixpkgs.nixlore.dev>
References: <472235@nixpkgs.nixlore.dev> <472235.rc2633322960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472235#discussion_r2658468997
X-GitHub-Login: SuperSandro2000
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

We set zed.enableMail explicitly and only a basic sendmail wrapper which requires no setuid.
