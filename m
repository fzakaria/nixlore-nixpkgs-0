From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tribler: init module
Date: Thu, 08 Jan 2026 14:52:00 +0000
Message-ID: <472113.rc2672668121@nixpkgs.nixlore.dev>
In-Reply-To: <472113.rc2669800810@nixpkgs.nixlore.dev>
References: <472113@nixpkgs.nixlore.dev> <472113.rc2669800810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472113#discussion_r2672668121
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tribler.nix b/nixos/modules/services/web-apps/tribler.nix
> @@ -0,0 +1,115 @@
> [...]
> +        CORE_API_KEY = "${cfg.apiKey}";
> +      };
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        StateDirectory = mkIf (cfg.dataDir == "/var/lib/tribler") "tribler";

yeah, my thought was if its at the default for dataDir then that means the person using the service has not made a directory already, so I could just use systemd's StateDirectory to have the dir created by systemd. but if the person has provided a setting for that, then I dont want systemd to make a /var/lib/<blah> folder.

Is there a better way to express that?
