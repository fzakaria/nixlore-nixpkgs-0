From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Mon, 16 Feb 2026 14:08:30 +0000
Message-ID: <485285.rc2812613377@nixpkgs.nixlore.dev>
In-Reply-To: <485285.rc2801705682@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev> <485285.rc2801705682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#discussion_r2812613377
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -178,6 +348,67 @@ in
> [...]
> +        ProtectControlGroups = "yes";
> +        ProtectKernelModules = "yes";
> +        ProtectKernelTunables = "yes";
> +        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK";
> +        RestrictNamespaces = "yes";
> +        RestrictRealtime = "yes";
> +        RestrictSUIDSGID = "yes";
> +        MemoryDenyWriteExecute = "no"; # v8 JIT requires memory segments to be Writable-Executable.

Yes, probably, however, the task runner launcher service is in charge of running both the python runner and the javascript runner in subprocesses (from what I understand) anyway, so we can't remove it.
