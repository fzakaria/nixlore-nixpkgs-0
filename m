From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbit-manage: init at 4.6.5
Date: Wed, 17 Dec 2025 15:58:45 +0000
Message-ID: <466747.rc2627631317@nixpkgs.nixlore.dev>
In-Reply-To: <466747.r3588411789@nixpkgs.nixlore.dev>
References: <466747@nixpkgs.nixlore.dev> <466747.r3588411789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466747#discussion_r2627631317
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit_manage.nix b/nixos/modules/services/torrent/qbit_manage.nix
> @@ -0,0 +1,583 @@
> [...]
> +              ++ webServerFlags
> +              ++ commandFlags;
> +            in
> +            "${lib.getExe cfg.package} ${lib.concatStringsSep " " flags}";
> +
> +          EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +
> +          # Hardening

Good that much attention is paid to hardening. Did consider using DynamicUser?
