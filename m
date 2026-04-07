From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: set cap_sys_nice capability
Date: Tue, 07 Apr 2026 04:50:54 +0000
Message-ID: <507419.rc3042916391@nixpkgs.nixlore.dev>
In-Reply-To: <507419.patch.da13d40d003f@nixpkgs.nixlore.dev>
References: <507419@nixpkgs.nixlore.dev> <507419.patch.da13d40d003f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507419#discussion_r3042916391
X-GitHub-Login: JohnRTitor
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

I do not know enough about security wrappers to review. Does this make PID/UID of Hyprland a member of root? If yes, this is undesirable as Hyprland is and should be run as a user service. 

CC @LeSuisse @mweinelt who might be familiar with this option.
