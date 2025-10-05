From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add upmpdcli (and dependencies)
Date: Sun, 05 Oct 2025 04:37:22 +0000
Message-ID: <438210.rc2404270003@nixpkgs.nixlore.dev>
In-Reply-To: <438210@nixpkgs.nixlore.dev>
References: <438210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438210#discussion_r2404270003
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/upmpdcli.nix b/nixos/modules/services/audio/upmpdcli.nix
> @@ -0,0 +1,88 @@
> [...]
> +}:
> +
> +with pkgs;
> +with lib;
> +
> +let
> +  uid = config.ids.uids.upmpdcli;
> +  gid = config.ids.gids.upmpdcli;

I don't think these exists, see `nixos/modules/misc/ids.nix`. I see you are setting `DynamicUser = true` as well, could you try getting it to work with that instead?
