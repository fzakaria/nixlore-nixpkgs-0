From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/git: support system-wide gitattributes
Date: Thu, 26 Feb 2026 11:52:11 +0000
Message-ID: <484471.rc2858601696@nixpkgs.nixlore.dev>
In-Reply-To: <484471.rc2733685347@nixpkgs.nixlore.dev>
References: <484471@nixpkgs.nixlore.dev> <484471.rc2733685347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484471#discussion_r2858601696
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

I think this is a case where the HM interface could use some improvement, too, so let's do it better here and then change the option on HM's side.
