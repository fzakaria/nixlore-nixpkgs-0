From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/profiles/bashless: init
Date: Sun, 28 Sep 2025 19:26:52 +0000
Message-ID: <435428.rc2386291957@nixpkgs.nixlore.dev>
In-Reply-To: <435428.rc2383567649@nixpkgs.nixlore.dev>
References: <435428@nixpkgs.nixlore.dev> <435428.rc2383567649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435428#discussion_r2386291957
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -36,6 +36,13 @@ in
> [...]
>  
> +    environment.enableShell = lib.mkOption {
> +      default = true;
> +      description = ''
> +        Whether to enable a shell on your system.
> +      '';
> +    };
> +

Renamed the option to `environment.shell.enable` (as that makes more sense in my mind), switched to `mkEnableOption`, marked it internal, and explained what it does and its constraints in more detail.

Also added a separate `boot.initrd.systemd.shell.enable` option to control the behaviour in the initrd.
