From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chainctl: init at 0.2.416
Date: Mon, 18 May 2026 06:50:39 +0000
Message-ID: <519985.rc3256876763@nixpkgs.nixlore.dev>
In-Reply-To: <519985.r4307859210@nixpkgs.nixlore.dev>
References: <519985@nixpkgs.nixlore.dev> <519985.r4307859210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519985#discussion_r3256876763
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chainctl.nix b/nixos/modules/programs/chainctl.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.programs.chainctl;
> +in
> +{
> +  options.programs.chainctl = {

There's no point in having this module if all it does is adding a package to `environment.systemPackages` which people can also do directly. NixOS modules are usually introduced when a service/program has some configuration capabilities (e.g. a configuration file). Then the module supplies the nix glue in order to be able to configure the program with nix, instead of writing e.g. a YAML file.
