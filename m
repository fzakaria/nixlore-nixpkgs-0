From: "BenZuckier" <BenZuckier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fluentd: add environmentFile option
Date: Sat, 21 Nov 2026 04:51:32 +0000
Message-ID: <575059.rc4650616767@nixpkgs.nixlore.dev>
In-Reply-To: <575059.patch.b9a15e585791@nixpkgs.nixlore.dev>
References: <575059@nixpkgs.nixlore.dev> <575059.patch.b9a15e585791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575059#discussion_r4650616767
X-GitHub-Login: BenZuckier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/fluentd.nix b/nixos/modules/services/logging/fluentd.nix
> @@ -45,6 +55,7 @@ in
>        serviceConfig = {
>          ExecStart = "${cfg.package}/bin/fluentd -c ${pkgs.writeText "fluentd.conf" cfg.config} ${pluginArgs}";
>          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];

i think due to the signup above, changing the environment file might require a full reload, not just restart. call that out?
