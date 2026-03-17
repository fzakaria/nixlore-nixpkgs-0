From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Tue, 17 Mar 2026 16:53:00 +0000
Message-ID: <500271.rc2948198334@nixpkgs.nixlore.dev>
In-Reply-To: <500271.rc2948130495@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.rc2948130495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r2948198334
X-GitHub-Login: dblsaiko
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

Does Dovecot already include these if you don't set ssl_dh, or should I include one of the recommended parameters like https://github.com/docker-mailserver/docker-mailserver/pull/1463, or should I leave it up to users?
