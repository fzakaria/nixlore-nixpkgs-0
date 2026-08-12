From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: init
Date: Wed, 12 Aug 2026 08:58:03 +0000
Message-ID: <511659.rc3764976385@nixpkgs.nixlore.dev>
In-Reply-To: <511659.rc3759690902@nixpkgs.nixlore.dev>
References: <511659@nixpkgs.nixlore.dev> <511659.rc3759690902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511659#discussion_r3764976385
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/kvrocks.nix b/nixos/modules/services/databases/kvrocks.nix
> @@ -0,0 +1,247 @@
> [...]
> +  #   max_files = maxclients + rocksdb.max_open_files + min_reserved_fds
> +  #   min_reserved_fds = 128  (listen sockets, logs, persistence, misc)
> +  openFilesReserved = 128;
> +
> +  useSocketActivation = cfg.listenStream != null;
> +
> +  configFile = format.generate "kvrocks.conf" (
> +    cfg.settings

Removed all `null` values.
