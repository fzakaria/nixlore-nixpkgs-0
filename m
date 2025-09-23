From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: allow adding new ACME certificates without nginx restart
Date: Tue, 23 Sep 2025 22:55:34 +0000
Message-ID: <445544.rc2373631507@nixpkgs.nixlore.dev>
In-Reply-To: <445544.rc2373629565@nixpkgs.nixlore.dev>
References: <445544@nixpkgs.nixlore.dev> <445544.rc2373629565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445544#discussion_r2373631507
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1491,164 +1491,194 @@ in
> [...]
> +          name:
> +          lib.nameValuePair name {
> +            before = [ "nginx.service" ];
> +            wantedBy = [ "nginx.service" ];
> +          }
> +        ) (builtins.map (name: "acme-${name}") vhostCertNames)
> +      )
> +    );

Also I like `lib.forEach` when the function is longer than a single line, but that subjective, so up to you!
```suggestion
    # When reload is enabled, add the systemd dependency to the acme unit to prevent restarts
    # of the nginx.service unit.
    // lib.optionalAttrs cfg.enableReload (
      lib.listToAttrs (
        lib.forEach vhostCertNames (
          name:
          lib.nameValuePair "acme-${name}" {
            before = [ "nginx.service" ];
            wantedBy = [ "nginx.service" ];
          }
        )
      )
    );
```

(And locally I have a `forEachToAttrs` cause this pattern is pretty common :))
