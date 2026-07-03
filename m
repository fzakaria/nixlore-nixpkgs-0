From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/matrix-authentication-service: fix extra config file loading
Date: Fri, 03 Jul 2026 19:50:17 +0000
Message-ID: <537261.rc3521650588@nixpkgs.nixlore.dev>
In-Reply-To: <537261.patch.084023c72af0@nixpkgs.nixlore.dev>
References: <537261@nixpkgs.nixlore.dev> <537261.patch.084023c72af0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537261#discussion_r3521650588
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -387,16 +401,21 @@ in
> [...]
> -        ExecStartPre = ''
> -          ${getExe cfg.package} config check \
> -            ${concatMapStringsSep " " (x: "--config ${x}") ([ configFile ] ++ cfg.extraConfigFiles)}
> +        LoadCredential =
> +          (lib.imap0 (i: path: "config-${toString i}:${path}") cfg.extraConfigFiles)
> +          ++ (lib.mapAttrsToList (name: path: "${name}:${path}") cfg.credentials);
> +        ExecStartPre = pkgs.writeShellScript "mas-prepare" ''
> +          envsubst -i ${configFile} > /run/matrix-authentication-service/config.yaml

maybe we should only replace $CREDENTIALS_DIRECTORY ?
