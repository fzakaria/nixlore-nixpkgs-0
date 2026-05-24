From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Sun, 24 May 2026 11:55:02 +0000
Message-ID: <512785.rc3294389945@nixpkgs.nixlore.dev>
In-Reply-To: <512785.rc3294249939@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev> <512785.rc3294249939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#discussion_r3294389945
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
> @@ -61,7 +61,14 @@ in
> [...]
>      {
>        programs.command-not-found = {
> -        enable = lib.mkDefault (builtins.pathExists cfg.dbPath);
> +        /*
> +          - command-not-found itself defaults to false (priority 1500).
> +          - Minimal profile uses mkDefault (priority 1000).
> +
> +          We want this option to take precedence over command-not-found's option default (<1500),

> Do you mean setting this value in `mkOption`'s default attribute? I can't because this references to `config` and will break documentation generation.

Can't we do
```nix
{
  default = builtins.pathExists cfg.dbPath;
  defaultText = lib.literalExpression "builtins.pathExists cfg.dbPath";
}
```
