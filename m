From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: add plugins option to install Nix-managed plugins
Date: Mon, 25 Aug 2025 14:42:12 +0000
Message-ID: <436793.rc2298309302@nixpkgs.nixlore.dev>
In-Reply-To: <436793.patch.3c573e209bd4@nixpkgs.nixlore.dev>
References: <436793@nixpkgs.nixlore.dev> <436793.patch.3c573e209bd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436793#discussion_r2298309302
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -130,12 +143,27 @@ in
> [...]
> +                map (plugin: ''
> +                  ${getExe pkgs.coreutils "mkdir"} -p \
> +                    plugins-local/src/${plugin.provider}/${plugin.owner} \
> +                  && ${getExe pkgs.coreutils "ln"} -s \
> +                    ${plugin} \
> +                    plugins-local/src/${plugin.provider}/${plugin.owner}/${plugin.pname}
> +                '') cfg.plugins
> +              )}

```suggestion
              ${concatMapStrings (plugin: ''
                  ${getExe pkgs.coreutils "mkdir"} -p \
                    plugins-local/src/${plugin.provider}/${plugin.owner} \
                  && ${getExe pkgs.coreutils "ln"} -s \
                    ${plugin} \
                    plugins-local/src/${plugin.provider}/${plugin.owner}/${plugin.pname}
                '') cfg.plugins
              }
```
