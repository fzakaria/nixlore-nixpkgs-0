From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mail-tlsa-check-exporter: init at 0-unstable-2025-06-12, nixos/prometheus-exporters/mail-tlsa-check: init
Date: Mon, 08 Jun 2026 14:13:47 +0000
Message-ID: <527698.rc3373873972@nixpkgs.nixlore.dev>
In-Reply-To: <527698.rc3372955394@nixpkgs.nixlore.dev>
References: <527698@nixpkgs.nixlore.dev> <527698.rc3372955394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527698#discussion_r3373873972
X-GitHub-Login: bartoostveen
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

Yeah sure, I'll get rid of it :)
