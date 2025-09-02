From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crowdsec: init module
Date: Tue, 02 Sep 2025 23:39:41 +0000
Message-ID: <437310.rc2317423060@nixpkgs.nixlore.dev>
In-Reply-To: <437310.rc2304315789@nixpkgs.nixlore.dev>
References: <437310@nixpkgs.nixlore.dev> <437310.rc2304315789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437310#discussion_r2317423060
X-GitHub-Login: TornaxO7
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

Ooh, ok, that makes more sense now.

> So I guess we just need to add an assert with a nice message to the `parsePortFromURLOption` function.

I'm so sorry but... I think that I'm not understanding your intention here :sob: .
In my eyes, the url is already correctly checked and is wrapped in a context with a custom error message.
