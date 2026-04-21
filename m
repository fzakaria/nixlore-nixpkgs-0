From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lightdm: add option to enable numlock at boot
Date: Tue, 21 Apr 2026 01:06:05 +0000
Message-ID: <495090.rc3114465181@nixpkgs.nixlore.dev>
In-Reply-To: <495090.patch.8a64c06f8f98@nixpkgs.nixlore.dev>
References: <495090@nixpkgs.nixlore.dev> <495090.patch.8a64c06f8f98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495090#discussion_r3114465181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
> @@ -275,7 +286,7 @@ in
>      services.accounts-daemon.enable = true;
>  
>      # Enable the accounts daemon to find lightdm's dbus interface
> -    environment.systemPackages = [ lightdm ];
> +    environment.systemPackages = [ lightdm ] ++ lib.optional cfg.autoNumlock pkgs.numlockx;

Do we need the new package for dbus?
