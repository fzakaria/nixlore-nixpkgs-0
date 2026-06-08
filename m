From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mail-tlsa-check-exporter: init at 0-unstable-2025-06-12, nixos/prometheus-exporters/mail-tlsa-check: init
Date: Mon, 08 Jun 2026 11:48:03 +0000
Message-ID: <527698.rc3372934849@nixpkgs.nixlore.dev>
In-Reply-To: <527698.patch.cd65877bf57c@nixpkgs.nixlore.dev>
References: <527698@nixpkgs.nixlore.dev> <527698.patch.cd65877bf57c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527698#discussion_r3372934849
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mail-tlsa-check.nix b/nixos/modules/services/monitoring/prometheus/exporters/mail-tlsa-check.nix
> @@ -0,0 +1,161 @@
> [...]
> +      message = "cfg.local is set, but Dovecot is not enabled!";
> +    }
> +  ];
> +
> +  serviceOpts = {
> +    requires =
> +      optional (cfg.local && cfg.settings.smtp.hostname != null) "postfix.service"
> +      ++ optional (cfg.local && cfg.settings.imap.hostname != null) "dovecot.service";

That makes the service not start when my Postfix is down? But in that case the probe should just fail cleanly.

The `requires` term is much to strong imo. I think this should be fine without any hard dependency.
