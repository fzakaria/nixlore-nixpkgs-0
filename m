From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Tue, 17 Mar 2026 05:34:38 +0000
Message-ID: <500271.rc2944502813@nixpkgs.nixlore.dev>
In-Reply-To: <500271.rc2943894198@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.rc2943894198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r2944502813
X-GitHub-Login: dblsaiko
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

It shouldn't do that either. Try what I just pushed.
