From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Tue, 17 Mar 2026 17:08:14 +0000
Message-ID: <500271.rc2948294715@nixpkgs.nixlore.dev>
In-Reply-To: <500271.rc2948130495@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.rc2948130495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r2948294715
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -624,36 +670,104 @@ in
> [...]
>      security.pam.services.dovecot2 = mkIf cfg.enablePAM { };
>  
> -    security.dhparams = mkIf (cfg.sslServerCert != null && cfg.enableDHE) {
> +    # TODO: auto-detect whether this should be enabled based on certificate like it used to be
> +    security.dhparams = mkIf cfg.enableDHE {
>        enable = true;
>        params.dovecot2 = { };
>      };

I don't think we should set any, because we can't gurantee that the list will stay maintained going forward.

For reference, this is what we do in nixos-mailserver:

```nix
        ssl_min_protocol = "TLSv1.2";
        ssl_prefer_server_ciphers = false;
        ssl_cipher_list = lib.concatStringsSep ":" [
          # TLS1.3
          "TLS_AES_128_GCM_SHA256"
          "TLS_CHACHA20_POLY1305_SHA256"
          "TLS_AES_256_GCM_SHA384"
          # TLS1.2
          "ECDHE-ECDSA-AES128-GCM-SHA256"
          "ECDHE-ECDSA-CHACHA20-POLY1305"
          "ECDHE-ECDSA-AES256-GCM-SHA384"
        ];
        ssl_curve_list = lib.concatStringsSep ":" [
          "X25519MLKEM768"
          "X25519"
          "prime256v1"
          "secp384r1"
        ];
```

With the exception of `ssl_server_prefer_ciphers = "client"` this should apply to 2.4 as well.
