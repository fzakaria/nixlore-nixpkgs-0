From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tribler: init module
Date: Sat, 10 Jan 2026 23:30:40 +0000
Message-ID: <472113.rc2679066310@nixpkgs.nixlore.dev>
In-Reply-To: <472113.rc2669800810@nixpkgs.nixlore.dev>
References: <472113@nixpkgs.nixlore.dev> <472113.rc2669800810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472113#discussion_r2679066310
X-GitHub-Login: SuperSandro2000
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

I would use `lib.hasPrefix "/var/lib/" cfg.dataDir`
