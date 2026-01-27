From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/git: support system-wide gitattributes
Date: Tue, 27 Jan 2026 20:21:25 +0000
Message-ID: <484471.rc2733685347@nixpkgs.nixlore.dev>
In-Reply-To: <484471.patch.0ca83066d160@nixpkgs.nixlore.dev>
References: <484471@nixpkgs.nixlore.dev> <484471.patch.0ca83066d160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484471#discussion_r2733685347
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
> @@ -84,6 +84,13 @@ in
>  
>          enablePureSSHTransfer = lib.mkEnableOption "Enable pure SSH transfer in server side by adding git-lfs-transfer to environment.systemPackages";
>        };
> +
> +      attributes = lib.mkOption {
> +        type = lib.types.listOf lib.types.str;

I feel like `lib.types.lines` might be better due to the line based nature of this file.
