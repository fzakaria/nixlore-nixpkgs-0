From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Fri, 13 Feb 2026 00:32:05 +0000
Message-ID: <485285.rc2801705682@nixpkgs.nixlore.dev>
In-Reply-To: <485285.patch.f8ec773b6058@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev> <485285.patch.f8ec773b6058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#discussion_r2801705682
X-GitHub-Login: gepbird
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

I assume this is only for the javascript code runner which could be behind an optional, but probably we don't want to complicate things by conditional hardening.
