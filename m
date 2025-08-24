From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/temporal: init module
Date: Sun, 24 Aug 2025 14:06:41 +0000
Message-ID: <436466.rc2296675117@nixpkgs.nixlore.dev>
In-Reply-To: <436466.patch.397d5560f235@nixpkgs.nixlore.dev>
References: <436466@nixpkgs.nixlore.dev> <436466.patch.397d5560f235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436466#discussion_r2296675117
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/temporal/default.nix b/nixos/modules/services/cluster/temporal/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +        ExecStart = ''
> +          ${cfg.package}/bin/temporal-server --root / --config /etc/temporal/ -e temporal-server start \
> +          ${lib.escapeShellArgs cfg.extraFlags}
> +        '';
> +        User = cfg.user;
> +        Group = cfg.group;
> +        Restart = "on-failure";
> +        DynamicUser = usingDefaultUserAndGroup && usingDefaultDataDir;

Please create user and group explicitly to make sure they have stable ids
> However, UID/GIDs are recycled after a unit is terminated. Care should be taken that any processes running as part of a unit for which dynamic users/groups are enabled do not leave files or directories owned by these users/groups around, as a different unit might get the same UID/GID assigned later on, and thus gain access to these files or directories.

https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#DynamicUser=

```suggestion
```
