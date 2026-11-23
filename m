From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroclaw: 0.8.4 -> 0.9.0
Date: Mon, 23 Nov 2026 05:18:27 +0000
Message-ID: <588887.rc4662073625@nixpkgs.nixlore.dev>
In-Reply-To: <588887.patch.0541e4bcade7@nixpkgs.nixlore.dev>
References: <588887@nixpkgs.nixlore.dev> <588887.patch.0541e4bcade7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588887#discussion_r4662073625
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/zeroclaw.nix b/nixos/modules/services/misc/zeroclaw.nix
> @@ -0,0 +1,211 @@
> [...]
> +      isSystemUser = true;
> +      group = cfg.group;
> +      home = cfg.stateDir;
> +      createHome = false;
> +      description = "ZeroClaw agent daemon user";
> +    };
> +
> +    users.groups.${cfg.group} = lib.mkIf (cfg.group == "zeroclaw") { };

Can't we use DynamicUser for this service ?
