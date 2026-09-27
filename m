From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nixos/hardware.fw-fanctrl + package fw-fanctrl
Date: Sun, 27 Sep 2026 14:52:58 +0000
Message-ID: <526318.rc4115790007@nixpkgs.nixlore.dev>
In-Reply-To: <526318.patch.bd19c24461a5@nixpkgs.nixlore.dev>
References: <526318@nixpkgs.nixlore.dev> <526318.patch.bd19c24461a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526318#discussion_r4115790007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -113,28 +119,49 @@ in
> [...]
>        finalConfig = lib.attrsets.recursiveUpdate defaultConfig cfg.config;
>        configFile = configFormat.generate "custom.json" finalConfig;
> +
> +      fw-fanctrl =
> +        if cfg.frameworkToolPackage == pkgs.framework-tool then
> +          cfg.package
> +        else
> +          cfg.package.override { inherit (cfg) frameworkToolPackage; };

```suggestion
      fw-fanctrl = cfg.package.override { framework-tool = cfg.frameworkToolPackage; };
```
This should be a no-op
