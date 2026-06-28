From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Sun, 28 Jun 2026 08:11:28 +0000
Message-ID: <534821.rc3487569398@nixpkgs.nixlore.dev>
In-Reply-To: <534821.rc3464955073@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev> <534821.rc3464955073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#discussion_r3487569398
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

I don't think the second udev rule is even necessary at all (it seems to already be the default):
```
SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_INPUT_TOUCHPAD}=="1", GROUP="input", MODE="0640"
```
Someone pls let me know whether I'm on the right track and should I remove it
