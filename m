From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Wed, 16 Sep 2026 22:24:58 +0000
Message-ID: <552103.rc4031334777@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc4000901064@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc4000901064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4031334777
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

Addressed in [eliasp/nixpkgs@improve-552103](https://github.com/eliasp/nixpkgs/commits/improve-552103/)
