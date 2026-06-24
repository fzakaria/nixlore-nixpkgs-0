From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Wed, 24 Jun 2026 06:43:23 +0000
Message-ID: <534821.rc3465065328@nixpkgs.nixlore.dev>
In-Reply-To: <534821.rc3464955073@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev> <534821.rc3464955073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#discussion_r3465065328
X-GitHub-Login: yzhou216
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

> What is this for?

I'm not too sure to be honest.  It was [mentioned](https://github.com/Indra55/bezel#setup) in Bezel's README:

> NixOS Users: Add this to your configuration.nix instead of creating the file manually:
> ```nix
> hardware.uinput.enable = true;
> services.udev.extraRules = ''
>   KERNEL=="event*", SUBSYSTEM=="input", GROUP="input", MODE="0660"
> '';
> ```

> This rule looks general enough that either it is already the default or there are existing modules for it.

Thanks for pointing it out, I'll look into it.
