From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sane-backends: avoid LD_LIBRARY_PATH fuckery
Date: Tue, 03 Nov 2026 20:21:38 +0000
Message-ID: <582714.rc4460002244@nixpkgs.nixlore.dev>
In-Reply-To: <582714.patch.051c3b921aaf@nixpkgs.nixlore.dev>
References: <582714@nixpkgs.nixlore.dev> <582714.patch.051c3b921aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582714#discussion_r4460002244
X-GitHub-Login: symphorien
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

`or []` looks like a pitfall people could easily fall into. for example you have not adapted epkowa to add this passthru attribute and this would have resulted in no error and a non functional backend.
