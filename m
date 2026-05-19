From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] command-not-found: don't require lib.mkForce to set dbPath
Date: Tue, 19 May 2026 15:44:43 +0000
Message-ID: <517324.rc3267630683@nixpkgs.nixlore.dev>
In-Reply-To: <517324.patch.213f12982d75@nixpkgs.nixlore.dev>
References: <517324@nixpkgs.nixlore.dev> <517324.patch.213f12982d75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517324#discussion_r3267630683
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
> @@ -33,7 +33,10 @@ in
>  
>      enable = lib.mkOption {
>        type = lib.types.bool;
> -      default = false;
> +      default = builtins.pathExists cfg.dbPath;
> +      defaultText = lib.literalExpression ''
> +        builtins.pathExists cfg.dbPath

```suggestion
        builtins.pathExists config.programs.command-not-found.dbPath
```
`cfg` is a local variable defined inside let-in, so using it as a literal expression is inappropriate.
