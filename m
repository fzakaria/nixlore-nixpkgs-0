From: "rwyattwalker" <rwyattwalker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elastic-agent
Date: Fri, 20 Feb 2026 21:59:16 +0000
Message-ID: <488750.rc2835266265@nixpkgs.nixlore.dev>
In-Reply-To: <488750.rc2830850621@nixpkgs.nixlore.dev>
References: <488750@nixpkgs.nixlore.dev> <488750.rc2830850621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488750#discussion_r2835266265
X-GitHub-Login: rwyattwalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/elastic-agent.nix b/nixos/modules/services/monitoring/elastic-agent.nix
> @@ -0,0 +1,153 @@
> [...]
> +    services.elastic-agent = {
> +      enable = lib.mkEnableOption "Elastic Agent";
> +      package = lib.mkPackageOption pkgs "elastic-agent" { };
> +      ca = lib.mkOption {
> +        type = lib.types.path;
> +        description = "Path to root certificate for server verification used by Elastic Agent and Fleet Server";
> +      };
> +      yml = lib.mkOption {

This is a yaml configuration file that the package needs to have at startup. It is not intended to have more than a few lines in it as this module is to be used for using a fleet managed instance of elastic agent.
