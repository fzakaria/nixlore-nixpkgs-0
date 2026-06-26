From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Fri, 26 Jun 2026 05:24:51 +0000
Message-ID: <534821.rc3479312421@nixpkgs.nixlore.dev>
In-Reply-To: <534821.rc3464955073@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev> <534821.rc3464955073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#discussion_r3479312421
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

Also, sorry, I made a mistake, please forgive me:

I should've written 0440 instead of 0600

The dev also mentioned that ID_INPUT_TOUCH might not be valid so it's better to use ID_INPUT_TOUCHPAD I think

corrected version:
```
SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_INPUT_TOUCHPAD}=="1", GROUP="input", MODE="0440"
KERNEL=="uinput", MODE="0660", GROUP="input", OPTIONS+="static_node=uinput"
```
I will update my fork and Bezel PR
