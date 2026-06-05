From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/fuse: disable by default
Date: Fri, 05 Jun 2026 19:09:50 +0000
Message-ID: <528369.rc3364810345@nixpkgs.nixlore.dev>
In-Reply-To: <528369.patch.bd44b6318872@nixpkgs.nixlore.dev>
References: <528369@nixpkgs.nixlore.dev> <528369.patch.bd44b6318872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528369#discussion_r3364810345
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
> @@ -333,6 +333,7 @@ in
>      boot.kernel.sysctl."net.core.wmem_max" = lib.mkDefault 7500000;
>  
>      programs.fuse = lib.mkIf (cfg.autoMount && cfg.settings.Mounts.FuseAllowOther) {
> +      enable = true;
>        userAllowOther = true;
>      };

`programs.fuse.enable` needs to be set to true if `cfg.autoMount`.
`cfg.settings.Mounts.FuseAllowOther` is independent and has nothing to do with fuse being enabled or not.
