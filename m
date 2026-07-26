From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sun, 26 Jul 2026 02:42:34 +0000
Message-ID: <545814.rc3651591797@nixpkgs.nixlore.dev>
In-Reply-To: <545814.patch.6d90761131fd@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.patch.6d90761131fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3651591797
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freenet-core.nix b/nixos/modules/services/networking/freenet-core.nix
> @@ -0,0 +1,188 @@
> [...]
> +      serviceConfig = {
> +        ExecStart = lib.escapeShellArgs command;
> +        User = cfg.user;
> +        Group = cfg.group;
> +        WorkingDirectory = cfg.dataDir;
> +        Nice = cfg.nice;
> +        UMask = "0077";
> +        Restart = "on-failure";

Freenode also exits if there's an available update -- you want to add `RestartPreventExitStatus = [42 43]` to avoid restarting if there's an update available (42) or if another instance is detected (43).
