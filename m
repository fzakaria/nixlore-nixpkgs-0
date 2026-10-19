From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 19:50:42 +0000
Message-ID: <573013.rc4318153807@nixpkgs.nixlore.dev>
In-Reply-To: <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4318153807
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/affine-server.nix b/nixos/modules/services/web-apps/affine-server.nix
> @@ -0,0 +1,484 @@
> [...]
> +                "postgresql://${cfg.database.user}${
> +                  lib.optionalString (cfg.database.password != null) ":${cfg.database.password}"
> +                }@${cfg.database.host}:${toString cfg.database.port}/${cfg.database.name}";
> +          };
> +
> +          preStart = ''
> +            # https://github.com/toeverything/AFFiNE/blob/d897bb3d84099e54a6b3c0bd5f4265f8aa87d190/packages/backend/server/src/base/config/register.ts#L284
> +            ${utils.genJqSecretsReplacementSnippet cfg.settings "${cfg.dataDir}/.affine/config/config.json"}

```suggestion
            ${utils.genJqSecretsReplacementSnippet cfg.settings "${stateDir}/.affine/config/config.json"}
```
