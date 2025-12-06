From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] knot-resolver{,-manager}_6: init at 6.0.16 and nixos/knot-resolver: init
Date: Sat, 06 Dec 2025 08:25:26 +0000
Message-ID: <463467.rc2594655868@nixpkgs.nixlore.dev>
In-Reply-To: <463467.rc2594621445@nixpkgs.nixlore.dev>
References: <463467@nixpkgs.nixlore.dev> <463467.rc2594621445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463467#discussion_r2594655868
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
> @@ -134,6 +135,9 @@ in
>  
>    ###### implementation
>    config = lib.mkIf cfg.enable {
> +    assertions = lib.optionals (lib.versions.major cfg.package.version > 5) [

Let's continue on the fixing PR
https://github.com/NixOS/nixpkgs/pull/468361
