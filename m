From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.fw-fanctrl: add package option and refactor using lib.attrsets.recursiveUpdate
Date: Sun, 27 Jul 2025 17:18:54 +0000
Message-ID: <428029.rc2234065984@nixpkgs.nixlore.dev>
In-Reply-To: <428029.rc2232180896@nixpkgs.nixlore.dev>
References: <428029@nixpkgs.nixlore.dev> <428029.rc2232180896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428029#discussion_r2234065984
X-GitHub-Login: arunoruto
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

I created the `ectoolPackage` option, but if further packages are needed, we can always add an `extraPackages` option!
