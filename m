From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sun, 13 Sep 2026 22:29:03 +0000
Message-ID: <552103.rc4001103420@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc4000901064@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc4000901064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4001103420
X-GitHub-Login: 0x57e11a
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

`STALWART_RECOVERY_MODE`, `STALWART_RECOVERY_MODE_PORT`, and `STALWART_PUBLIC_URL` should definitely be moved to `Environment` and optional where necessary, thanks for catching that!

AFAIK systemd `Environment` doesnt support bash command substitution, which is necessary for `STALWART_RECOVERY_ADMIN`, as the password needs to be passed in the env var in plaintext *and* have the username + `:` prepended
