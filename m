From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Fri, 06 Nov 2026 10:48:02 +0000
Message-ID: <524420.rc4491606138@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4491606138
X-GitHub-Login: nullcubee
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

```suggestion
            ":${toString cfg.port}".extraConfig = ''
```

So, I only just now got around to updating my server that is using this module, and I have ran into a slight issue: Having this be `domain:port` breaks running caddy behind a different reverse proxy (i.e. nginx).

My best idea for how to fix this is to add a `caddy.reverseProxy` option, or `caddy.domain` option, or similar, but I'm not sure what's best.
