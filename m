From: "djds" <djds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: support bzip2, lz4 and zstd compression formats
Date: Tue, 02 Dec 2025 21:21:45 +0000
Message-ID: <466666.rc2582815881@nixpkgs.nixlore.dev>
In-Reply-To: <466666.rc2578970299@nixpkgs.nixlore.dev>
References: <466666@nixpkgs.nixlore.dev> <466666.rc2578970299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466666#discussion_r2582815881
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -11,78 +11,78 @@ let
> [...]
> +        exec '${apparmor-parser}/bin/apparmor_parser' -I '${apparmor-profiles}/etc/apparmor.d' "$@"
> +      '')
> +    ]
> +    ++ lib.optionals config.services.ceph.client.enable [ ceph-client ]
> +    ++ lib.optionals config.virtualisation.vswitch.enable [ config.virtualisation.vswitch.package ]
> +    ++ lib.optionals config.boot.zfs.enabled [
> +      config.boot.zfs.package
> +      "${config.boot.zfs.package}/lib/udev"

Fixed this with the `linkFarm` call.
