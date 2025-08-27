From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crowdsec: init module
Date: Wed, 27 Aug 2025 12:40:51 +0000
Message-ID: <437310.rc2303813410@nixpkgs.nixlore.dev>
In-Reply-To: <437310.patch.a2c6b5e6af20@nixpkgs.nixlore.dev>
References: <437310@nixpkgs.nixlore.dev> <437310.patch.a2c6b5e6af20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437310#discussion_r2303813410
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,961 @@
> [...]
> +              lib.strings.toInt (lib.last (lib.strings.splitString ":" url))
> +            );
> +        in
> +        lib.mkIf cfg.openFirewall [
> +          cfg.settings.general.prometheus.listen_port
> +          parsePortFromURLOption
> +          cfg.settings.general.api.server.listen_uri
> +          "config.services.crowdsec.settings.general.api.server.listen_uri"

These three lines should be in round brackets/parentheses, since it's a function call to `parsePortFromURLOption`. Without them, they're seen as three different "ports" to be opened in the firewall, and it fails because they aren't integers in (0, 65536).
