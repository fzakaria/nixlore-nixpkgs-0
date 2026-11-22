From: "prophetofxenu" <prophetofxenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fluentd: add environmentFile option
Date: Sun, 22 Nov 2026 23:59:17 +0000
Message-ID: <575059.rc4660671891@nixpkgs.nixlore.dev>
In-Reply-To: <575059.rc4650616767@nixpkgs.nixlore.dev>
References: <575059@nixpkgs.nixlore.dev> <575059.rc4650616767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575059#discussion_r4660671891
X-GitHub-Login: prophetofxenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/fluentd.nix b/nixos/modules/services/logging/fluentd.nix
> @@ -45,6 +55,7 @@ in
>        serviceConfig = {
>          ExecStart = "${cfg.package}/bin/fluentd -c ${pkgs.writeText "fluentd.conf" cfg.config} ${pluginArgs}";
>          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];

I don't follow, can you clarify?

If by changing the environment file you mean updating the content of the file, then yes I believe that would require `systemctl daemon-reload` first, but is that not expected knowledge of the user? systemd usually warns the user of such cases anyways.
