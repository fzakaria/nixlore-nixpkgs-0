From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sun, 01 Nov 2026 14:15:32 +0000
Message-ID: <524420.rc4436003148@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4436003148
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,356 @@
> [...]
> +        '';
> +
> +        virtualHosts =
> +          let
> +            domain = optionalString (!cfg.enableTraefik && cfg.domain != null) "${cfg.domain}";
> +          in
> +          {
> +            "${domain}:${toString cfg.port}".extraConfig = ''

```suggestion
          let
            domain = optionalString (!cfg.enableTraefik && cfg.caddyDomain != null) "${cfg.caddyDomain}";
          in
          {
            "${domain}:${toString cfg.caddyPort}".extraConfig = ''
```
