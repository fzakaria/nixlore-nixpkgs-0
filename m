From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmpfiles: fix layer inversion
Date: Wed, 08 Apr 2026 12:33:21 +0000
Message-ID: <507873.rc3051326268@nixpkgs.nixlore.dev>
In-Reply-To: <507873.patch.b6f7d1c851e9@nixpkgs.nixlore.dev>
References: <507873@nixpkgs.nixlore.dev> <507873.patch.b6f7d1c851e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507873#discussion_r3051326268
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
> @@ -297,94 +297,105 @@ in
> [...]
>  
> -  config = lib.mkIf (cfg.enable && nixPackage.pname != "lix") {
> -    environment.systemPackages = [
> -      nixPackage
> -      pkgs.nix-info
> -    ]
> -    ++ lib.optional (config.programs.bash.completion.enable) pkgs.nix-bash-completions;
> +  config = lib.mkMerge [

It would be much cleaner IMO if you dropped the mkMerge and use the lix condition only on environment.systemPackages.

```suggestion
  config = lib.mkIf cfg.enable {
```
