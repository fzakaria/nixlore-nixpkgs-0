From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: allow root wrapper to be disabled
Date: Tue, 28 Jul 2026 16:03:57 +0000
Message-ID: <540487.rc3667196250@nixpkgs.nixlore.dev>
In-Reply-To: <540487.rc3561593705@nixpkgs.nixlore.dev>
References: <540487@nixpkgs.nixlore.dev> <540487.rc3561593705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540487#discussion_r3667196250
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -76,6 +76,15 @@ in
> [...]
>      };
> +
> +    rootWrapper.enable = lib.mkEnableOption null // {
> +      description = ''
> +        Whether to wrap the `Hyprland` binary and make it owned by the `root` user, and grant CAP_SYS_NICE.
> +
> +        Replace this if you have issues with certain variables not being set, such as TZDIR.
> +      '';

Makes sense.
