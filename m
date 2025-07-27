From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.fw-fanctrl: add package option and refactor using lib.attrsets.recursiveUpdate
Date: Sun, 27 Jul 2025 15:10:12 +0000
Message-ID: <428029.rc2234025295@nixpkgs.nixlore.dev>
In-Reply-To: <428029.rc2232180896@nixpkgs.nixlore.dev>
References: <428029@nixpkgs.nixlore.dev> <428029.rc2232180896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428029#discussion_r2234025295
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -98,30 +93,36 @@ in
> [...]
> +      finalConfig = lib.attrsets.recursiveUpdate defaultConfig cfg.config;
> +      configFile = configFormat.generate "custom.json" finalConfig;
> +    in
> +    lib.mkIf cfg.enable {
> +      environment.systemPackages = [
> +        cfg.package
> +        pkgs.fw-ectool
> +      ];

But I would name the option something like `cfg.ectoolPackage` as we need to refer it in the service.
