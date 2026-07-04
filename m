From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/matrix-authentication-service: fix extra config file loading
Date: Sat, 04 Jul 2026 10:05:28 +0000
Message-ID: <537261.rc3522967916@nixpkgs.nixlore.dev>
In-Reply-To: <537261.patch.084023c72af0@nixpkgs.nixlore.dev>
References: <537261@nixpkgs.nixlore.dev> <537261.patch.084023c72af0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537261#discussion_r3522967916
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -390,13 +409,20 @@ in
> [...]
> +          ++ (lib.mapAttrsToList (name: path: "${name}:${path}") cfg.credentials);
> +        ExecStartPre = pkgs.writeShellScript "mas-prepare" ''
> +          ${getExe' pkgs.gettext "envsubst"} \
> +            '$CREDENTIALS_DIRECTORY' \
> +            < ${configFile} \
> +            > /run/matrix-authentication-service/config.yaml
> +          ${getExe cfg.package} config check --config ${runtimeConfig} \
> +            ${concatMapStringsSep " " (x: "--config ${x}") cfg.extraConfigFiles}

Oh wait this shouldn't use `cfg.extraConfigFiles`, but the arguments from CREDENTIALS_DIRECTORY. Fixing.
