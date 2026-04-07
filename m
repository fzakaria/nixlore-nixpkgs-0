From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Tue, 07 Apr 2026 22:32:31 +0000
Message-ID: <501051.rc3048218309@nixpkgs.nixlore.dev>
In-Reply-To: <501051.rc3037090190@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.rc3037090190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3048218309
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/yamtrack.nix b/nixos/modules/services/web-apps/yamtrack.nix
> @@ -0,0 +1,133 @@
> [...]
> +    virtualHost = mkOption {
> +      type = types.nullOr types.str;
> +      description = ''
> +        The nginx virtualHost to configure for yamtrack.
> +        For more control set additional options in i.e. `services.nginx.virtualHosts.yamtrack`.
> +        By default this is accessible as yamtrack.localhost.
> +      '';
> +      default = "yamtrack";

I think with the intention of choosing which virtualHost this configures, "yamtrack" is a sensible default to end up configuring `services.nginx.virtualHosts.yamtrack`. Other modules that I found doing this include tt-rss, rss-bridge, icingaweb2, grav, freshrss, ...
Other services like smokeping for example don't even let the user change this and always use their service name as the name for the virtualHost.
