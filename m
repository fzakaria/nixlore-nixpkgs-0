From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixosTests: do not depend on nix by default
Date: Tue, 18 Aug 2026 00:27:45 +0000
Message-ID: <553728.rc3799922251@nixpkgs.nixlore.dev>
In-Reply-To: <553728.patch.4c9db6cedbb2@nixpkgs.nixlore.dev>
References: <553728@nixpkgs.nixlore.dev> <553728.patch.4c9db6cedbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553728#discussion_r3799922251
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -994,7 +999,10 @@ in
>            mapper =
>              name: cfg:
>              optional (cfg.networkNamespace != null && (cfg.privateNetwork || cfg.interfaces != [ ]))
> -              "containers.${name}.networkNamespace is mutally exclusive to containers.${name}.privateNetwork and containers.${name}.interfaces.";
> +              "containers.${name}.networkNamespace is mutally exclusive to containers.${name}.privateNetwork and containers.${name}.interfaces."
> +            ++
> +              optional (cfg.config.nix.enable && cfg.config.nix.daemon.enable && !config.nix.daemon.enable)
> +                "${options.containers}.${strings.escapeNixIdentifier name} requires a Nix daemon but the host does not provided it, as option ${options.nix.daemon.enable} is disabled";

```suggestion
                "${options.containers}.${strings.escapeNixIdentifier name} requires a Nix daemon but the host does not provide it, as option ${options.nix.daemon.enable} is disabled";
```
