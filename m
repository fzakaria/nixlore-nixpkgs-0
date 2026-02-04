From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] papra: init at 26.2.2, nixos/papra: init
Date: Wed, 04 Feb 2026 17:36:10 +0000
Message-ID: <485134.rc2765180823@nixpkgs.nixlore.dev>
In-Reply-To: <485134.rc2761113472@nixpkgs.nixlore.dev>
References: <485134@nixpkgs.nixlore.dev> <485134.rc2761113472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485134#discussion_r2765180823
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/papra.nix b/nixos/modules/services/web-apps/papra.nix
> @@ -0,0 +1,71 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.papra = {
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Restart = "on-failure";
> +        ExecStartPre = "${lib.getExe pkgs.tsx} ${cfg.package}/lib/src/scripts/migrate-up.script.ts";
> +        ExecStart = "${cfg.package}/bin/papra";
> +        DynamicUser = true;

`systemd` `chown`s the state directory to the `DynamicUser` UID, and tries to keep that UID consistent so it does not have to `chown`, so unless Papra or SQLite care about the UID somewhere other than the permissions, it should be fine.
