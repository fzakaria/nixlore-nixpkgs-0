From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-init: add more strict assertions for required config
Date: Sat, 11 Oct 2025 12:38:50 +0000
Message-ID: <450775.rc2422788005@nixpkgs.nixlore.dev>
In-Reply-To: <450775.patch.8f5d10fd7e94@nixpkgs.nixlore.dev>
References: <450775@nixpkgs.nixlore.dev> <450775.patch.8f5d10fd7e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450775#discussion_r2422788005
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/nixos-init.nix b/nixos/modules/system/activation/nixos-init.nix
> @@ -24,7 +24,15 @@ in
> [...]
> +        message = "nixos-init can only be used with boot.initrd.systemd.enable";
> +      }
> +      {
> +        assertion = config.system.etc.overlay.enable;
> +        message = "nixos-init can only be used with system.etc.overlay.enable";
> +      }
> +      {
> +        assertion = config.services.userborn.enable;

nixos-init also works under systemd sysusers
```
assertion = config.services.userborn.enable || config.systemd.sysusers.enable;
```
