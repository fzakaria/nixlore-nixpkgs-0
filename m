From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sun, 16 Aug 2026 04:47:51 +0000
Message-ID: <524420.rc3790964074@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3790964074
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-wings.nix b/nixos/modules/services/misc/pelican-wings.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +    openFirewall = mkEnableOption "firewall rules for Wings. Will open both the SFTP port 2022 and the apiPort. Disable if you're using a reverse proxy and open 2022 manually.";
> +    domain = mkOption {
> +      type = types.str;
> +      description = "the domain to run Wings on. Must be reachable from the panel and from all clients accessing the panel";
> +    };
> +
> +    environment = mkOption {

nit: I know you already got a review from @GetPsyched about the naming of these options, and for the panel I think `environment` makes more sense, but I think for the wings you should revert the option names back to what you had originally.

The reason being that "environment" implies the format of environment variables, i.e. `NAME=value` and for the panel that is what you use, but for the wings you're instead using yaml syntax (`name: value`) and I think having them named "environment" is confusing. This is especially true for `secretEnvironmentFile` where (from the name at least) it sounds like you're making an environment file to be included with the systemd service and provide secret environment variables.
