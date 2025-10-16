From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add fastnetmon_web_api systemd service
Date: Thu, 16 Oct 2025 13:04:59 +0000
Message-ID: <452563.rc2435838581@nixpkgs.nixlore.dev>
In-Reply-To: <452563.patch.342436c5f8ed@nixpkgs.nixlore.dev>
References: <452563@nixpkgs.nixlore.dev> <452563.patch.342436c5f8ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452563#discussion_r2435838581
X-GitHub-Login: h7x4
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

You might want to add restart triggers (but that should probably be done for the other services as well, so it's no big deal if dealt with in another pr)

```suggestion
        after = [ "fastnetmon.service" ];
        restartTriggers = [ config.environment.etc."fastnetmon/fastnetmon.conf".source ];
```
