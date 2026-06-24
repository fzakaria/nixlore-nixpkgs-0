From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Wed, 24 Jun 2026 20:38:59 +0000
Message-ID: <534821.rc3470139705@nixpkgs.nixlore.dev>
In-Reply-To: <534821.rc3464955073@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev> <534821.rc3464955073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#discussion_r3470139705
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

> I think the following rules would be better
>
> ```
> SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_INPUT_TOUCH}=="1", GROUP="input", MODE="0600"
> KERNEL=="uinput", MODE="0660", GROUP="input", OPTIONS+="static_node=uinput"
> ```

Done.  Thanks for the suggestion!
