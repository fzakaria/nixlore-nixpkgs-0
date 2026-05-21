From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: link lua stubs
Date: Thu, 21 May 2026 20:36:50 +0000
Message-ID: <522782.rc3284180054@nixpkgs.nixlore.dev>
In-Reply-To: <522782.patch.57d93f0b835c@nixpkgs.nixlore.dev>
References: <522782@nixpkgs.nixlore.dev> <522782.patch.57d93f0b835c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522782#discussion_r3284180054
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -83,6 +83,9 @@ in
>        {
>          environment.systemPackages = [ cfg.package ];
>  
> +        # Allows lua stub file to be accessed from /run/current-system/sw/share/hypr
> +        environment.pathsToLink = [ "/share/hypr" ];

Actually, please nest these under a single `environment` key
