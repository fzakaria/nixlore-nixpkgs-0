From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Tue, 17 Mar 2026 16:41:53 +0000
Message-ID: <500271.rc2948130495@nixpkgs.nixlore.dev>
In-Reply-To: <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r2948130495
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

Generating your own dhparams is not a best practice any more since [RFC7919](https://www.rfc-editor.org/rfc/rfc7919.html).

In nixos-mailserver we yanked dhparams completely.  We're on EC/Hybrid PQ key exchanges only.

Point being: We should maybe just drop this integration, since DHE has run its course.
