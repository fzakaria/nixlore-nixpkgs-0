From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mail-tlsa-check-exporter: init at 0-unstable-2025-06-12, nixos/prometheus-exporters/mail-tlsa-check: init
Date: Mon, 08 Jun 2026 11:51:43 +0000
Message-ID: <527698.rc3372955394@nixpkgs.nixlore.dev>
In-Reply-To: <527698.patch.cd65877bf57c@nixpkgs.nixlore.dev>
References: <527698@nixpkgs.nixlore.dev> <527698.patch.cd65877bf57c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527698#discussion_r3372955394
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mail-tlsa-check.nix b/nixos/modules/services/monitoring/prometheus/exporters/mail-tlsa-check.nix
> @@ -0,0 +1,161 @@
> [...]
> +    {
> +      assertion = cfg.local && cfg.settings.smtp.hostname != null -> config.services.postfix.enable;
> +      message = "cfg.local is set, but Postfix is not enabled!";
> +    }
> +    {
> +      assertion = cfg.local && cfg.settings.imap.hostname != null -> config.services.dovecot.enable;
> +      message = "cfg.local is set, but Dovecot is not enabled!";
> +    }

I'm not sure why this should be tied to postfix/dovecot as opposed to exim/cyrus for example.
