From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add dbus support
Date: Sun, 07 Dec 2025 03:58:23 +0000
Message-ID: <452735.rc2595909747@nixpkgs.nixlore.dev>
In-Reply-To: <452735.rc2595492292@nixpkgs.nixlore.dev>
References: <452735@nixpkgs.nixlore.dev> <452735.rc2595492292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452735#discussion_r2595909747
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -449,7 +467,7 @@ in
>  
>      services.firewalld.packages = [ cfg.package ];
>  
> -    systemd.packages = [ cfg.package ];
> +    systemd.packages = [ cfg.package ] ++ lib.optional cfg.dbus.enable cfg.dbus.package;

Sorry, you're right! I missed this was `systemd.packages` and not `environment.systemPackages`. No problem then.
