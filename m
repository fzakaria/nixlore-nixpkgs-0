From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmpfiles: fix layer inversion
Date: Wed, 08 Apr 2026 13:45:27 +0000
Message-ID: <507873.rc3051752961@nixpkgs.nixlore.dev>
In-Reply-To: <507873.rc3051326268@nixpkgs.nixlore.dev>
References: <507873@nixpkgs.nixlore.dev> <507873.rc3051326268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507873#discussion_r3051752961
X-GitHub-Login: roberth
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

There seems to be significant duplication between definitions in lix and nix-daemon.nix, but I'd much prefer to make incremental small refactors. E.g. lix reviewers shouldn't have to worry about the correctness of this first commit when they review a follow-up PR that addresses the duplication.
