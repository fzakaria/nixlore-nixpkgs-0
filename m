From: "oskardotglobal" <oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Mon, 09 Nov 2026 09:21:56 +0000
Message-ID: <524420.rc4511166854@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc4491606138@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc4491606138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4511166854
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,339 @@
> [...]
> +        enable = mkDefault true;
> +
> +        virtualHosts =
> +          let
> +            domain = optionalString (cfg.domain != null) "${cfg.domain}";
> +          in
> +          {
> +            "${domain}:${toString cfg.port}".extraConfig = ''

Done; I've added a `caddy.domain` and documented the new changes.
