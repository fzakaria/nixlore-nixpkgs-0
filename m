From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/fuse: disable by default
Date: Tue, 09 Jun 2026 14:20:52 +0000
Message-ID: <528369.rc3381375629@nixpkgs.nixlore.dev>
In-Reply-To: <528369.patch.bd44b6318872@nixpkgs.nixlore.dev>
References: <528369@nixpkgs.nixlore.dev> <528369.patch.bd44b6318872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528369#discussion_r3381375629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
> @@ -332,8 +332,9 @@ in
>      boot.kernel.sysctl."net.core.rmem_max" = lib.mkDefault 7500000;
>      boot.kernel.sysctl."net.core.wmem_max" = lib.mkDefault 7500000;
>  
> -    programs.fuse = lib.mkIf (cfg.autoMount && cfg.settings.Mounts.FuseAllowOther) {
> -      userAllowOther = true;
> +    programs.fuse = {
> +      enable = cfg.autoMount;
> +      userAllowOther = cfg.settings.Mounts.fuseAllowOther;

```suggestion
      enable = lib.mkIf cfg.autoMount true;
      userAllowOther = lib.mkIf cfg.settings.Mounts.fuseAllowOther true;
```
or as an alternative to @Luflosi
