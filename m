From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crowdsec: init module
Date: Wed, 27 Aug 2025 15:21:29 +0000
Message-ID: <437310.rc2304326928@nixpkgs.nixlore.dev>
In-Reply-To: <437310.patch.a2c6b5e6af20@nixpkgs.nixlore.dev>
References: <437310@nixpkgs.nixlore.dev> <437310.patch.a2c6b5e6af20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437310#discussion_r2304326928
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,959 @@
> [...]
> +            url: option:
> +            builtins.addErrorContext "`${option}` requires a port to be specified, but we failed to parse a port from '${url}'" (
> +              lib.strings.toInt (lib.last (lib.strings.splitString ":" url))
> +            );
> +        in
> +        lib.mkIf cfg.openFirewall [
> +          cfg.settings.general.prometheus.listen_port
> +          (parsePortFromURLOption cfg.settings.general.api.server.listen_uri "config.services.crowdsec.settings.general.api.server.listen_uri")

I question why we need a `parsePortFromURLOption` function at all, when it is only used once.

Would it make more sense to use `let` bindings to make the "extract a port" logic more readable? Or even `lib.pipe` it?
