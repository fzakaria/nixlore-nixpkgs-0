From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: Add more lockdown options
Date: Sat, 20 Dec 2025 05:10:33 +0000
Message-ID: <471670.rc2636791299@nixpkgs.nixlore.dev>
In-Reply-To: <471670.patch.120ad0d54598@nixpkgs.nixlore.dev>
References: <471670@nixpkgs.nixlore.dev> <471670.patch.120ad0d54598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471670#discussion_r2636791299
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -449,9 +449,35 @@ in
> [...]
> +          RestrictRealtime = true;
> +          RestrictSUIDSGID = true;
> +          RemoveIPC = true;
> +          SystemCallArchitectures = "native";
> +          SystemCallFilter = [
> +            "@system-service"
> +            "~@privileged"
> +          ];

I also have `SystemCallErrorNumber = "EPERM";` in my config, which shows a better error message I think. Might be worth adding.

Quoting `man systemd.exec`:

> It is recommended to enforce system call allow lists for all long-running system services. Specifically, the following lines are a relatively safe basic choice for the majority of system services:
>
>               [Service]
>               SystemCallFilter=@system-service
>               SystemCallErrorNumber=EPERM
