From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: replace `mkdir` in systemd units with `*Directory` equivalents
Date: Wed, 29 Oct 2025 12:35:32 +0000
Message-ID: <450232.rc2472846398@nixpkgs.nixlore.dev>
In-Reply-To: <450232@nixpkgs.nixlore.dev>
References: <450232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450232#discussion_r2472846398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/uptime.nix b/nixos/modules/services/monitoring/uptime.nix
> @@ -113,8 +113,7 @@ in
>            NODE_ENV = cfg.nodeEnv;
>            NODE_PATH = "${pkgs.nodePackages.node-uptime}/lib/node_modules/node-uptime/node_modules";
>          };
> -        # Ugh, need to wait for web service to be up
> -        preStart = if cfg.enableWebService then "sleep 1s" else "mkdir -p /var/lib/uptime";

Glad we changed this :)
