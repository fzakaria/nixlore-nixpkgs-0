From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twingate: 2026.160.6555 -> 2026.239.6882
Date: Tue, 15 Sep 2026 09:41:16 +0000
Message-ID: <557145.rc4014189352@nixpkgs.nixlore.dev>
In-Reply-To: <557145.patch.6151c25fc4ba@nixpkgs.nixlore.dev>
References: <557145@nixpkgs.nixlore.dev> <557145.patch.6151c25fc4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557145#discussion_r4014189352
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/twingate.nix b/nixos/modules/services/networking/twingate.nix
> @@ -17,7 +17,7 @@ in
>    config = lib.mkIf cfg.enable {
>      systemd.packages = [ cfg.package ];
>      systemd.services.twingate = {
> -      serviceConfig.ExecStartPre = "${lib.getExe' pkgs.coreutils "cp"} -r --update=none ${cfg.package}/etc/twingate/. /etc/twingate/";
> +      preStart = "cp -r --update=none ${cfg.package}/etc/twingate/. /etc/twingate/";

why this change? i believe we prefer `ExecStartPre` to `preStart`... ex: (https://github.com/NixOS/nixpkgs/pull/481638)
