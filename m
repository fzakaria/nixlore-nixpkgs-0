From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crowdsec-firewall-bouncer: use cscli from the nix store instead of /run/current-system/sw/bin
Date: Mon, 02 Feb 2026 18:11:41 +0000
Message-ID: <476312.rc2755634251@nixpkgs.nixlore.dev>
In-Reply-To: <476312.patch.429633bd8399@nixpkgs.nixlore.dev>
References: <476312@nixpkgs.nixlore.dev> <476312.patch.429633bd8399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476312#discussion_r2755634251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
> @@ -231,7 +231,7 @@ in
>            after = [ "crowdsec.service" ];
>            wants = after;
>            script = ''
> -            cscli=/run/current-system/sw/bin/cscli
> +            cscli=${lib.getExe' config.services.crowdsec.package "cscli"}

Why not add cscli to path (that is on the same level as script)?
