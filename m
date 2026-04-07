From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: set cap_sys_nice capability
Date: Tue, 07 Apr 2026 03:56:59 +0000
Message-ID: <507419.rc3042780067@nixpkgs.nixlore.dev>
In-Reply-To: <507419.patch.da13d40d003f@nixpkgs.nixlore.dev>
References: <507419@nixpkgs.nixlore.dev> <507419.patch.da13d40d003f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507419#discussion_r3042780067
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -83,6 +83,13 @@ in
>        {
>          environment.systemPackages = [ cfg.package ];
>  
> +        security.wrappers.Hyprland = {
> +          owner = "root";
> +          group = "root";
> +          capabilities = "cap_sys_nice+ep";
> +          source = "${cfg.package}/bin/Hyprland";

```suggestion
          source = lib.getExe cfg.package;
```
