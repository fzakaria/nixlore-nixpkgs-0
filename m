From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crowdsec: init module
Date: Thu, 28 Aug 2025 04:51:17 +0000
Message-ID: <437310.rc2306163858@nixpkgs.nixlore.dev>
In-Reply-To: <437310.rc2304315789@nixpkgs.nixlore.dev>
References: <437310@nixpkgs.nixlore.dev> <437310.rc2304315789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437310#discussion_r2306163858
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

> I think that sounds reasonable. May I ask which `check` function you mean?

The one that @MattSturgeon was referring to. I'm guessing he meant the `check` function for the URL option, but we don't have a URL option, just a general `settings`option...
