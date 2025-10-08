From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pretalx: run pretalx-manage migrate on plugin changes and upgrades
Date: Wed, 08 Oct 2025 23:11:55 +0000
Message-ID: <450102.rc2415213456@nixpkgs.nixlore.dev>
In-Reply-To: <450102.patch.ad9e817cc22e@nixpkgs.nixlore.dev>
References: <450102@nixpkgs.nixlore.dev> <450102.patch.ad9e817cc22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450102#discussion_r2415213456
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -439,16 +439,22 @@ in
> [...]
> -              echo "${cfg.package.version}" > "$versionFile"
> -            fi
> -          '';
> +          preStart =
> +            let
> +              versionString = lib.concatStringsSep "-" (
> +                [ cfg.package.version ] ++ map (p: p.version) cfg.plugins
> +              );

```suggestion
              versionString = lib.concatStringsSep "\n" (
                [ "pretalx-${cfg.package.version}" ] ++ map (plugin: "${plugin.pname}-${plugin.version)" cfg.plugins
              );
```

Slight preference for making this file and the expression more human-readable.
