From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add fastnetmon_web_api systemd service
Date: Mon, 27 Oct 2025 08:56:09 +0000
Message-ID: <452563.rc2464859662@nixpkgs.nixlore.dev>
In-Reply-To: <452563.rc2435838581@nixpkgs.nixlore.dev>
References: <452563@nixpkgs.nixlore.dev> <452563.rc2435838581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452563#discussion_r2464859662
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
> @@ -170,6 +172,31 @@ in
>          };
>        };
>  
> +      systemd.services.fastnetmon_web_api = lib.mkIf cfg.enableWebApi {
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "fastnetmon.service" ];

The fastnetmon.conf literally never changes. It just contains the login details for the mongodb, where the actual config is located. Whenever the config is changed via fcli, it will also send a SIGHUP to the main fastnetmon process to tell it to reload the configuration from the mongodb.
