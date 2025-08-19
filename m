From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: set systemd Type to notify-reload when possible
Date: Tue, 19 Aug 2025 14:10:39 +0000
Message-ID: <434262.rc2285404698@nixpkgs.nixlore.dev>
In-Reply-To: <434262.patch.866944f3342d@nixpkgs.nixlore.dev>
References: <434262@nixpkgs.nixlore.dev> <434262.patch.866944f3342d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434262#discussion_r2285404698
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -296,7 +297,7 @@ in
>              ProtectHome = true;
>              # XXX: We need AF_NETLINK to make the sendmail SUID binary from postfix work
>              RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK";
> -            Type = "notify";
> +            Type = if cfg.settings.systemd_interval != 0 then "notify-reload" else "notify";
>              ExecStart = "${poolOpts.phpPackage}/bin/php-fpm -y ${cfgFile} -c ${iniFile}";
>              ExecReload = "${pkgs.coreutils}/bin/kill -USR2 $MAINPID";

iiuc this is covered by the built-in behavior
> Behavior of notify-reload is similar to notify, with one difference: the SIGHUP UNIX process signal is sent to the service's main process when the service is asked to reload and the manager will wait for a notification about the reload being finished.

https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#Type=

```suggestion
```
