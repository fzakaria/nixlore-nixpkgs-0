From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bash/git-ps1: init
Date: Tue, 29 Jul 2025 05:54:07 +0000
Message-ID: <429233.rc2238609150@nixpkgs.nixlore.dev>
In-Reply-To: <429233.rc2238601659@nixpkgs.nixlore.dev>
References: <429233@nixpkgs.nixlore.dev> <429233.rc2238601659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429233#discussion_r2238609150
X-GitHub-Login: yzhou216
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

I'm not sure if making this overridable makes sense here, because the `git-prompt.sh` utility script is highly coupled to the official Git program, and I don't think overriding it is reasonable.
