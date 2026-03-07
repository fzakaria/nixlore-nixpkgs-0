From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: fix error when sendmail is not configured and zed is enabled
Date: Sat, 07 Mar 2026 12:38:32 +0000
Message-ID: <472235.rc2899641682@nixpkgs.nixlore.dev>
In-Reply-To: <472235.patch.91731180346c@nixpkgs.nixlore.dev>
References: <472235@nixpkgs.nixlore.dev> <472235.patch.91731180346c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472235#discussion_r2899641682
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -696,6 +696,10 @@ in
>              This error can be triggered by using an absolute path, such as `"/dev/disk/..."`.
>            '';
>          }
> +        {
> +          assertion = cfgZED.enableMail -> config.services.mail.sendmailSetuidWrapper.enable;
> +          message = "services.zfs.zed.enableMail requires services.mail.sendmailSetuidWrapper.enable to be enabled as otherwise no mail can be send.";

```suggestion
          message = "services.zfs.zed.enableMail requires services.mail.sendmailSetuidWrapper.enable to be enabled as otherwise no mail can be sent.";
```
