From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add ECH options and config gen support
Date: Mon, 30 Nov 2026 14:10:35 +0000
Message-ID: <573085.rc4740321037@nixpkgs.nixlore.dev>
In-Reply-To: <573085.rc4740286645@nixpkgs.nixlore.dev>
References: <573085@nixpkgs.nixlore.dev> <573085.rc4740286645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573085#discussion_r4740321037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1571,6 +1612,28 @@ in
> [...]
> +          ${lib.optionalString cfg.encryptedClientHello.enable ''
> +            if [ ! -e "${cfg.encryptedClientHello.configFile}" ]; then
> +              ${
> +                if (cfg.encryptedClientHello.publicName != null) then
> +                  ''
> +                    (
> +                      umask 077
> +                      ${lib.getExe pkgs.openssl_4_0} ech \

Opened https://github.com/NixOS/nixpkgs/pull/595579 but still need to test if it actually works
