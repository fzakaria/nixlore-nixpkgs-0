From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nixos/systemd: convert extraConfig to rfc 42
Date: Thu, 24 Jul 2025 16:43:13 +0000
Message-ID: <426692.rc2229023790@nixpkgs.nixlore.dev>
In-Reply-To: <426692.patch.fad6dbb9e676@nixpkgs.nixlore.dev>
References: <426692@nixpkgs.nixlore.dev> <426692.patch.fad6dbb9e676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426692#discussion_r2229023790
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -750,6 +669,13 @@ in
>          config.boot.extraSystemdUnitPaths != [ ]
>        ) "${builtins.concatStringsSep ":" config.boot.extraSystemdUnitPaths}:";
>      };
> +    systemd.settings.Manager = {
> +      ManagerEnvironment = lib.concatStringsSep " " (
> +        lib.mapAttrsToList (n: v: "${n}=${lib.escapeShellArg v}") cfg.managerEnvironment
> +      );

(I’d still like to see this RFC 42‐ized, but I agree that it can wait for another PR.)
