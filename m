From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crowdsec: init module
Date: Wed, 27 Aug 2025 15:37:50 +0000
Message-ID: <437310.rc2304390119@nixpkgs.nixlore.dev>
In-Reply-To: <437310.rc2304315789@nixpkgs.nixlore.dev>
References: <437310@nixpkgs.nixlore.dev> <437310.rc2304315789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437310#discussion_r2304390119
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,959 @@
> [...]
> +
> +      users.groups.${cfg.group} = lib.mapAttrs (name: lib.mkDefault) { };
> +
> +      networking.firewall.allowedTCPPorts =
> +        let
> +          parsePortFromURLOption =
> +            url: option:
> +            builtins.addErrorContext "`${option}` requires a port to be specified, but we failed to parse a port from '${url}'" (

A1: The URL comes from the `api.server.listen_uri` option, as documented here: https://docs.crowdsec.net/docs/next/configuration/crowdsec_configuration#api. It's the host + port where the server listens, e.g. it could be `localhost:8080` or `0.0.0.0:12345`. Since the docs mention that it must have a port, we could add it to the `check` function.

A2: Nope, the URL should be of the format "host:port".
