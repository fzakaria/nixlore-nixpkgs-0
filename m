From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Tue, 17 Mar 2026 16:09:16 +0000
Message-ID: <500271.rc2947916905@nixpkgs.nixlore.dev>
In-Reply-To: <500271.rc2946093427@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.rc2946093427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r2947916905
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -791,29 +908,70 @@ in
> [...]
>  
> -    warnings = warnAboutExtraConfigCollisions;
> +    warnings = optional isPre24 ''
> +      While Dovecot 2.3 is not yet deprecated or EOL,
> +      there is a newer version available in Nixpkgs (Dovecot 2.4).
> +      Check https://doc.dovecot.org/2.4.0/installation/upgrade/2.3-to-2.4.html
> +      before upgrading.
> +    '';

There is no more dovecot_2_4 (see https://github.com/NixOS/nixpkgs/pull/388463#discussion_r1999449097) so we can't do this. I can check for dovecot_2_3 though.
