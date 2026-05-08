From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-registry: fix mkIf misuse and OCI manifest test
Date: Fri, 08 May 2026 23:29:18 +0000
Message-ID: <497827.rc3211860367@nixpkgs.nixlore.dev>
In-Reply-To: <497827.patch.4607ff7cef9d@nixpkgs.nixlore.dev>
References: <497827@nixpkgs.nixlore.dev> <497827.patch.4607ff7cef9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497827#discussion_r3211860367
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/docker-registry.nix b/nixos/modules/services/misc/docker-registry.nix
> @@ -138,49 +124,69 @@ in
> [...]
> +
> +        networking.firewall = lib.mkIf cfg.openFirewall {
> +          allowedTCPPorts = [ cfg.port ];
> +        };
> +      }
> +
> +      (lib.mkIf cfg.enableRedisCache {
> +        services.dockerRegistry.extraConfig.redis = {

I think you should do this with

```suggestion
    services.dockerRegistry.extraConfig = lib.mkIf cfg.enableRedisCache {
```

as part of the rest of the options, and then there's no need for a `mkMerge`. That would shrink the diff.
