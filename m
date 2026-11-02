From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Mon, 02 Nov 2026 08:42:14 +0000
Message-ID: <524420.rc4440341145@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc4435995570@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc4435995570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4440341145
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,356 @@
> [...]
> +      description = "Path to a .env file containing secret configuration values. Merged before configuration at runtime so its values take precedence.";
> +    };
> +
> +    port = mkOption {
> +      type = types.port;
> +      default = 8081;
> +      description = "The port caddy listens on";
> +    };

But `domain` is used by pelican. If you set `domain = "http://localhost:8080"` and `port = 8080` as you currently would, would the caddy hostname look like this: `http://localhost:8080:8080`
And if you don't set the port in the domain then gets pelican confused.

Another approach would be to keep `domain` and `port` but add `schema` set `APP_URL = "${cfg.schema}://${domain}:${port}"` and `caddy.virtualHosts."${domain}:${port}" = {}`.

This would maybe the better solution anyway :thinking:
