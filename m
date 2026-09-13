From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sun, 13 Sep 2026 21:07:54 +0000
Message-ID: <552103.rc4000901064@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4000901064
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/default.nix b/nixos/modules/services/mail/stalwart/default.nix
> @@ -0,0 +1,414 @@
> [...]
> +            let
> +              cmd = lib.strings.join " " (
> +                (lib.optionals since0_16 [
> +                  "STALWART_RECOVERY_MODE=${toString cfg.recovery.enable}"
> +                  "STALWART_RECOVERY_MODE_PORT=${toString cfg.recovery.port}"
> +                  "STALWART_RECOVERY_ADMIN=${lib.escapeShellArg cfg.admin.username}:`cat ${lib.escapeShellArg cfg.admin.passwordFile}`"
> +                  "STALWART_PUBLIC_URL=${cfg.url}"
> +                ])

```suggestion
                  "STALWART_PUBLIC_URL=${cfg.url}"
                ]
                ++ lib.optionals cfg.recovery.enable [ "STALWART_RECOVERY_MODE_PORT=${toString cfg.recovery.port}" ]
                ++ lib.optionals cfg.admin.enable [ "STALWART_RECOVERY_ADMIN=${lib.escapeShellArg cfg.admin.username}:`cat ${lib.escapeShellArg cfg.admin.passwordFile}`" ]
                )
```
Prevents running into:
```
error: The option `services.stalwart.recovery.port' was accessed but has no value defined. Try setting the option.
```
or
```
error: The option `services.stalwart.admin.username' was accessed but has no value defined. Try setting the option.
```
