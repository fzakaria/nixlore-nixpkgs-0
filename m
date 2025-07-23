From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Wed, 23 Jul 2025 20:33:07 +0000
Message-ID: <427528.rc2226612562@nixpkgs.nixlore.dev>
In-Reply-To: <427528.patch.d7535dd04305@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.patch.d7535dd04305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r2226612562
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -123,30 +106,92 @@ let
> [...]
> +        ProtectHostname = true;
> +        ProtectKernelLogs = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        ProtectProc = "invisible";
> +        ProtectSystem = "strict";
> +        IPAddressDeny = "any";
> +        RemoveIPC = !cfg.userControlled; # wpa_cli requires IPC

Grep’ing the source code I can’t find any references to System V or POSIX IPC, but only UNIX sockets, which are not affected by `RemoveIPC`.

Are you certain that this is actually required?
