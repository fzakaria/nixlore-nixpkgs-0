From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/actual: Fix access denied errors by exposing user, group and dataDir options
Date: Sat, 20 Dec 2025 13:21:27 +0000
Message-ID: <470256.rc2637113527@nixpkgs.nixlore.dev>
In-Reply-To: <470256.patch.3a535dc67f4e@nixpkgs.nixlore.dev>
References: <470256@nixpkgs.nixlore.dev> <470256.patch.3a535dc67f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470256#discussion_r2637113527
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/actual.nix b/nixos/modules/services/web-apps/actual.nix
> @@ -80,12 +121,9 @@ in
>  
>        serviceConfig = {
>          ExecStart = getExe cfg.package;
> -        DynamicUser = true;
> -        User = "actual";
> -        Group = "actual";
> -        StateDirectory = "actual";
> +        StateDirectory = cfg.settings.dataDir;

This is not allowed by systemd. The state directory [must be a relative path](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=).

I'd say either include `StateDirectory=actual` at all times even if it isn't specifically used, or make it conditional based on the selected dataDir.

If you want to ensure that this path exists, you need to do that via an entry in `systemd.tmpfiles`
