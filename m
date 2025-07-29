From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bash/git-ps1: init
Date: Tue, 29 Jul 2025 05:49:23 +0000
Message-ID: <429233.rc2238601659@nixpkgs.nixlore.dev>
In-Reply-To: <429233.patch.e2dcac721ceb@nixpkgs.nixlore.dev>
References: <429233@nixpkgs.nixlore.dev> <429233.patch.e2dcac721ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429233#discussion_r2238601659
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bash/git-ps1.nix b/nixos/modules/programs/bash/git-ps1.nix
> @@ -0,0 +1,39 @@
> [...]
> +let
> +  cfg = config.programs.bash;
> +in
> +{
> +  options.programs.bash.gitPS1 = {
> +    enable = lib.mkEnableOption "Git branch indication for all interactive bash shells' PS1" // {
> +      default = false;
> +      package = lib.mkPackageOption pkgs "git" { };

```suggestion
      package = lib.mkPackageOption pkgs "git" {
        extraDescription = "Will default to the value of [](#opt-programs.git.package).";
      } // {
        default = config.programs.git.package;
      };
```
