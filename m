From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: add automatic backup support
Date: Sun, 23 Aug 2026 12:33:27 +0000
Message-ID: <553311.rc3838504264@nixpkgs.nixlore.dev>
In-Reply-To: <553311.patch.254b408e1112@nixpkgs.nixlore.dev>
References: <553311@nixpkgs.nixlore.dev> <553311.patch.254b408e1112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553311#discussion_r3838504264
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kvrocks-backup.nix b/nixos/modules/services/backup/kvrocks-backup.nix
> @@ -0,0 +1,183 @@
> [...]
> +      ];
> +
> +  cli = lib.concatMapStringsSep " " lib.escapeShellArg ([ redisCli ] ++ cliArgs);
> +
> +  backupDir = kvrocksCfg.settings.backup-dir;
> +  destDir = cfg.location;
> +  currentDir = "${destDir}/current";
> +  inProgressDir = "${destDir}/in-progress";

It's a bit painful to keep scrolling down and up and down again to remember these let bindings, would you mind moving them to be bound as part of the `script` expression? They don't seem to be used anywhere else.
