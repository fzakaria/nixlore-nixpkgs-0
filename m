From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autoUpgrade: add runGarbageCollection option
Date: Wed, 17 Sep 2025 19:08:41 +0000
Message-ID: <441565.rc2356500615@nixpkgs.nixlore.dev>
In-Reply-To: <441565.patch.af0d1d900bf2@nixpkgs.nixlore.dev>
References: <441565@nixpkgs.nixlore.dev> <441565.patch.af0d1d900bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441565#discussion_r2356500615
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -218,6 +227,7 @@ in
>  
>        restartIfChanged = false;
>        unitConfig.X-StopOnRemoval = false;
> +      unitConfig.OnSuccess = lib.optional cfg.runGarbageCollection "nix-gc.service";

This relies on `nix-gc.service` to be present, which won't be the case with the following config:
```nix
  system.autoUpgrade = {
    enable = true;
    runGarbageCollection = true;
  };
  nix.enable = false;
```
