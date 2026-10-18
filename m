From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add ECH options and config gen support
Date: Sun, 18 Oct 2026 20:26:24 +0000
Message-ID: <573085.rc4308600355@nixpkgs.nixlore.dev>
In-Reply-To: <573085.patch.42ee16ffa292@nixpkgs.nixlore.dev>
References: <573085@nixpkgs.nixlore.dev> <573085.patch.42ee16ffa292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573085#discussion_r4308600355
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1571,6 +1612,27 @@ in
> [...]
> +              ${
> +                if (cfg.encryptedClientHello.publicName != null) then
> +                  ''
> +                    (
> +                      umask 077
> +                      ${lib.getExe pkgs.openssl_4_0} ech \
> +                        -public_name "${cfg.encryptedClientHello.publicName}" \
> +                        -out "${cfg.encryptedClientHello.configFile}"

Nginx is OK with both ECHConfig & private-key being in this file?
Also, might be worth noting that the ech config is also in this file (AFAIU, the nginx post isn't very explicit about this either).
