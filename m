From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeroclaw: add nixos module
Date: Sun, 15 Mar 2026 12:21:35 +0000
Message-ID: <500045.rc2936671624@nixpkgs.nixlore.dev>
In-Reply-To: <500045.patch.522df29ff923@nixpkgs.nixlore.dev>
References: <500045@nixpkgs.nixlore.dev> <500045.patch.522df29ff923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500045#discussion_r2936671624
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

Can't we use DynamicUser ?
