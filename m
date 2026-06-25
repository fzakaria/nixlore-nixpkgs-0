From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Thu, 25 Jun 2026 08:41:58 +0000
Message-ID: <534821.rc3473025498@nixpkgs.nixlore.dev>
In-Reply-To: <534821.rc3464955073@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev> <534821.rc3464955073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#discussion_r3473025498
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bezel.nix b/nixos/modules/programs/bezel.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    hardware.uinput.enable = true;
> +    services.udev.extraRules = ''
> +      KERNEL=="event*", SUBSYSTEM=="input", GROUP="input", MODE="0660"
> +    '';

I think this is already the default... (without the rule I already seem to have r/w access to `/dev/input/event*`) but I have nothing against keeping them in case the defaults would change. The uinput rule seems to be necessary anyway. Also I think it might be cleaner to create a separate udev rule package and add the rules to `services.udev.packages` (I don't remember the exact option name)
