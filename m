From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.fw-fanctrl: add package option and refactor using lib.attrsets.recursiveUpdate
Date: Fri, 25 Jul 2025 23:20:55 +0000
Message-ID: <428029.rc2232180896@nixpkgs.nixlore.dev>
In-Reply-To: <428029.patch.15ad26705be8@nixpkgs.nixlore.dev>
References: <428029@nixpkgs.nixlore.dev> <428029.patch.15ad26705be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428029#discussion_r2232180896
X-GitHub-Login: 0x4A6F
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

Also wondering if there is a need to also introduce a `extraPackages` option because of `fw-ectool`, to be able to overwrite that.
```
systemPackages = [ cfg.package ] ++ cfg.extraPackages;
```
