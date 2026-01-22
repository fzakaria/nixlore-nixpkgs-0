From: "m-kuzmin" <m-kuzmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/cloudflared-service: Add support for token based tunnels
Date: Thu, 22 Jan 2026 20:47:09 +0000
Message-ID: <427964.rc2718577393@nixpkgs.nixlore.dev>
In-Reply-To: <427964.patch.92b8d4d92840@nixpkgs.nixlore.dev>
References: <427964@nixpkgs.nixlore.dev> <427964.patch.92b8d4d92840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427964#discussion_r2718577393
X-GitHub-Login: m-kuzmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -367,23 +434,35 @@ in
> [...]
> +          ];
> +          EnvironmentFile = lib.optional (tunnel.environmentFile != null) tunnel.environmentFile;
> +
> +          ExecStart =
> +            if tunnel.token != null then
> +              "${cfg.package}/bin/cloudflared tunnel run --token ${lib.escapeShellArg tunnel.token}"
> +            else if tunnel.tokenFile != null then
> +              "${cfg.package}/bin/cloudflared tunnel run --token-file /run/credentials/cloudflared-tunnel-${name}.service/credentials.json"

https://systemd.io/CREDENTIALS/#:~:text=but%20hardcoding%20this%20path%20is%20discouraged
> From service perspective the runtime path to find loaded credentials in is provided in the $CREDENTIALS_DIRECTORY environment variable. For system services the credential directory will be /run/credentials/<unit name>, **but hardcoding this path is discouraged, because it does not work for user services**. Packagers and system administrators may hardcode the credential path as a last resort for software that does not yet search for credentials relative to $CREDENTIALS_DIRECTORY.

I think it would be better to rewrite this using the environment variable given that the docs explicitly discourage using the /run path.
```nix
''
  ${cfg.package}/bin/cloudflared tunnel run --token-file "${CREDENTIALS_DIRECTORY}/credentials.json"
''
```
