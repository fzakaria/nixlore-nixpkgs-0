From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flood: add runDir option
Date: Thu, 23 Oct 2025 04:02:35 +0000
Message-ID: <453550.rc2453862761@nixpkgs.nixlore.dev>
In-Reply-To: <453550.patch.5f51c3c358e1@nixpkgs.nixlore.dev>
References: <453550@nixpkgs.nixlore.dev> <453550.patch.5f51c3c358e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453550#discussion_r2453862761
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
> @@ -56,7 +63,7 @@ in
>              cfg.host
>              "--port"
>              (toString cfg.port)
> -            "--rundir=/var/lib/flood"
> +            "--rundir=${cfg.stateDir}"

Since this service is `DynamicUser`, you'll likely want to bindmount this state directory as readwrite, since it will get a different UID/GID on each run.
