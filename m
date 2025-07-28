From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 28 Jul 2025 18:11:16 +0000
Message-ID: <428972.rc2237489958@nixpkgs.nixlore.dev>
In-Reply-To: <428972.rc2237379355@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev> <428972.rc2237379355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#discussion_r2237489958
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -693,6 +696,8 @@ in
>  
>      services.dbus.enable = true;
>  
> +    systemd.targets.multi-user.wants = [ "autovt@tty1.service" ];

So apparently systemd will just omit dependencies on "disabled" (actually masked in systemd terms) services, interesting. I'm testing the target stuff but I agree it's probably a better idea to keep this diff out of here.
