From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sane-backends: avoid LD_LIBRARY_PATH fuckery
Date: Tue, 03 Nov 2026 20:53:18 +0000
Message-ID: <582714.rc4460310533@nixpkgs.nixlore.dev>
In-Reply-To: <582714.rc4460002244@nixpkgs.nixlore.dev>
References: <582714@nixpkgs.nixlore.dev> <582714.rc4460002244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582714#discussion_r4460310533
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
> @@ -5,48 +5,28 @@
> [...]
> -  saneConfig = pkgs.mkSaneConfig {
> -    paths = backends;
> -    inherit (config.hardware.sane) disabledDefaultBackends;
> -  };
> -
> -  enabled = config.hardware.sane.enable || config.services.saned.enable;
>  
> +  extraBackendNames = builtins.concatMap (backend: backend.saneBackendNames or [ ]) cfg.extraBackends;

Yeah, added an assertion there.
