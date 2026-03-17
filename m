From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Tue, 17 Mar 2026 01:40:25 +0000
Message-ID: <500271.rc2943894198@nixpkgs.nixlore.dev>
In-Reply-To: <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r2943894198
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -624,37 +655,121 @@ in
> [...]
> +          // optionalAttrs (cfg.sieve.plugins != [ ]) { "sieve_plugins" = sievePlugins; }
> +          // optionalAttrs (cfg.sieve.extensions != [ ]) {
> +            "sieve_extensions" = concatStringsSep " " (map (el: "+${el}") cfg.sieve.extensions);
> +          }
> +          // optionalAttrs (cfg.sieve.globalExtensions != [ ]) {
> +            "sieve_global_extensions" = concatStringsSep " " (
> +              map (el: "+${el}") (
> +                cfg.sieve.globalExtensions ++ optional (cfg.sieve.pipeBins != [ ]) "vnd.dovecot.pipe"

This extension also doesn't get loaded any more, even though I have `pipeBins` configured. Intentional or not?

https://gitlab.com/simple-nixos-mailserver/nixos-mailserver/-/merge_requests/498#note_3164721327
