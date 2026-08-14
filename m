From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sstorytime: init at 0-unstable-2026-08-12
Date: Fri, 14 Aug 2026 07:42:54 +0000
Message-ID: <548837.rc3781972484@nixpkgs.nixlore.dev>
In-Reply-To: <548837.patch.18f6da582b5f@nixpkgs.nixlore.dev>
References: <548837@nixpkgs.nixlore.dev> <548837.patch.18f6da582b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837#discussion_r3781972484
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sstorytime.nix b/nixos/modules/services/web-apps/sstorytime.nix
> @@ -0,0 +1,255 @@
> [...]
> +    configDir = mkOption {
> +      type = types.path;
> +      default = "${cfg.package}/share/SSTconfig";
> +      defaultText = lib.literalExpression ''"''${config.services.sstorytime.package}/share/SSTconfig"'';
> +      description = ''
> +        Files installed under {file}`${configPath}` via {option}`environment.etc`
> +        (source ends in `/*` so nested etc entries can add files).
> +      '';

The description should describe the option and what it's used for rather than the implementation. As a user reading this, `environment.etc` and `/*` are invisible to me, which could be confusing.

```suggestion
      description = ''
        Directory that contains configuration files to be installed under {file}`${configPath}`.
      '';
```
