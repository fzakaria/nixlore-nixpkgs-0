From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd/{homed,userdbd}: add module options, SSH integration support
Date: Fri, 15 Aug 2025 15:30:06 +0000
Message-ID: <432439.rc2279270361@nixpkgs.nixlore.dev>
In-Reply-To: <432439.patch.8fdcd28f9d7d@nixpkgs.nixlore.dev>
References: <432439@nixpkgs.nixlore.dev> <432439.patch.8fdcd28f9d7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432439#discussion_r2279270361
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/userdbd.nix b/nixos/modules/system/boot/systemd/userdbd.nix
> @@ -2,17 +2,83 @@
> [...]
>      ];
>  
>      systemd.sockets.systemd-userdbd.wantedBy = [ "sockets.target" ];
> +
> +    # OpenSSH requires AuthorizedKeysCommand to be owned only by root.
> +    # Referencing `userdbctl` directly from the Nix store won't work, as
> +    # `/nix/store` is owned by the `nixbld` group.
> +    security.wrappers = lib.mkIf cfg.enableSSHSupport {

I don't think we need a wrapper for this. This could just use `/run/current-system/sw/bin/userdbctl`. At least on my system it seems to be owned by root.
