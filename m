From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/manyfold: init; manyfold: init at 0.153.4
Date: Sun, 06 Dec 2026 12:52:39 +0000
Message-ID: <587670.rc4816833209@nixpkgs.nixlore.dev>
In-Reply-To: <587670.patch.b8c978aaa82c@nixpkgs.nixlore.dev>
References: <587670@nixpkgs.nixlore.dev> <587670.patch.b8c978aaa82c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587670#discussion_r4816833209
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/manyfold.nix b/nixos/modules/services/web-apps/manyfold.nix
> @@ -0,0 +1,123 @@
> [...]
> +        Type = "exec";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        StateDirectory = "manyfold";
> +        WorkingDirectory = "/var/lib/manyfold";
> +        ExecStart = "${lib.getExe pkgs.goreman} -b ${toString cfg.port} start";
> +        Restart = "always";
> +        NoNewPrivileges = true;

some more hardening would be nice to see, please use [shh](https://github.com/desbma/shh) :)
