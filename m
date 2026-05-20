From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ydotool: autoload uinput kernel module
Date: Wed, 20 May 2026 06:19:25 +0000
Message-ID: <522053.rc3271623120@nixpkgs.nixlore.dev>
In-Reply-To: <522053.patch.6a6bd4202a47@nixpkgs.nixlore.dev>
References: <522053@nixpkgs.nixlore.dev> <522053.patch.6a6bd4202a47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522053#discussion_r3271623120
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ydotool.nix b/nixos/modules/programs/ydotool.nix
> @@ -33,6 +33,12 @@ in
>      lib.mkIf cfg.enable {
>        users.groups."${config.programs.ydotool.group}" = { };
>  
> +      # ydotoold opens /dev/uinput at startup but has ProtectKernelModules=true,
> +      # so it cannot autoload the uinput module itself. Load it at boot so the
> +      # device node exists when the service starts. Same pattern as
> +      # hardware.steam-hardware (#70499).
> +      boot.kernelModules = [ "uinput" ];

```suggestion
      # device node exists when the service starts.
      hardware.uinput.enable = true;
```
