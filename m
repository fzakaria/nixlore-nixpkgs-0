From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: fix check of config file
Date: Sun, 22 Mar 2026 13:22:25 +0000
Message-ID: <501959.rc2971520599@nixpkgs.nixlore.dev>
In-Reply-To: <501959.rc2970012225@nixpkgs.nixlore.dev>
References: <501959@nixpkgs.nixlore.dev> <501959.rc2970012225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501959#discussion_r2971520599
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -76,25 +76,26 @@ let
> [...]
>    confFile = pkgs.writeTextFile {
>      name = "named.conf";
>      checkPhase = ''
> -      runHook preCheck
> -      echo "Checking named configuration file...";
> -      ${lib.getExe' bindPkg "named-checkconf"} -z $target -t ${cfg.directory}
> -      runHook postCheck
> +      ${lib.optionalString cfg.checkConfig ''

Sounds reasonable to me.
