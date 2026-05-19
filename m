From: "d-r-a-b" <d-r-a-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] command-not-found: don't require lib.mkForce to set dbPath
Date: Tue, 19 May 2026 15:28:34 +0000
Message-ID: <517324.rc3267524873@nixpkgs.nixlore.dev>
In-Reply-To: <517324.rc3267414336@nixpkgs.nixlore.dev>
References: <517324@nixpkgs.nixlore.dev> <517324.rc3267414336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517324#discussion_r3267524873
X-GitHub-Login: d-r-a-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
> @@ -33,7 +33,10 @@ in
>  
>      enable = lib.mkOption {
>        type = lib.types.bool;
> -      default = false;
> +      default = lib.mkDefault (builtins.pathExists cfg.dbPath);
> +      defaultText = lib.literalExpression ''
> +        lib.mkDefault (builtins.pathExists cfg.dbPath)

I think this is the same as the other one? I'm going to mark resolved and I'm guessing you can unmark if I misunderstood
