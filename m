From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeroclaw: add nixos module
Date: Mon, 16 Mar 2026 10:58:55 +0000
Message-ID: <500045.rc2939629164@nixpkgs.nixlore.dev>
In-Reply-To: <500045.rc2936671624@nixpkgs.nixlore.dev>
References: <500045@nixpkgs.nixlore.dev> <500045.rc2936671624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500045#discussion_r2939629164
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/zeroclaw.nix b/nixos/modules/services/misc/zeroclaw.nix
> @@ -0,0 +1,374 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.tmpfiles.rules = [
> +      "d ${cfg.stateDir}           0700 ${cfg.user} ${cfg.group} -"
> +      "d ${cfg.stateDir}/workspace 0700 ${cfg.user} ${cfg.group} -"
> +    ];
> +
> +    users.users.${cfg.user} = {

Cool! I guess this agent daemon user is no longer required then?
