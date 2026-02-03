From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] papra: init at 26.2.2, nixos/papra: init
Date: Tue, 03 Feb 2026 21:39:24 +0000
Message-ID: <485134.rc2761113472@nixpkgs.nixlore.dev>
In-Reply-To: <485134.patch.ed235bc82584@nixpkgs.nixlore.dev>
References: <485134@nixpkgs.nixlore.dev> <485134.patch.ed235bc82584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485134#discussion_r2761113472
X-GitHub-Login: wariuccio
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

On a second thought I’m not sure if this should be a DynamicUser. Papra writes a SQLite database and the original copies of the documents it stores in the state directory.

@SuperSandro2000 do you think a dynamic user is fine or should I create a standard user?
