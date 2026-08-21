From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Fri, 21 Aug 2026 01:27:42 +0000
Message-ID: <524420.rc3826602763@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3826602763
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,333 @@
> [...]
> +    port = mkOption {
> +      type = types.port;
> +      default = 8081;
> +      description = "The port caddy listens on";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {

```suggestion
  config = mkIf cfg.enable {
      assertions = [
      {
        assertion = !(cfg.enableTraefik && cfg.domain == null);
        message = "`services.pelican-panel.domain` cannot be null while `services.pelican-panel.enableTraefik` is enabled";
      }
      {
        assertion =
          !(
            cfg.enableTraefik
            && (if cfg.domain == null then false else (match "^.*(:[[:digit:]]+)$" cfg.domain) != null)
          );
        message = "services.pelican-panel.domain` cannot contain a port while `services.pelican-panel.enableTraefik` is enabled";
      }
    ];
```

Domain edits 4, add asserts to prevent misconfigurations
