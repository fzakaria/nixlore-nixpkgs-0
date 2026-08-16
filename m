From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Sun, 16 Aug 2026 02:00:14 +0000
Message-ID: <524127.rc3790722757@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3672031988@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3672031988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3790722757
X-GitHub-Login: BenRaz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -130,29 +261,82 @@ in
> [...]
> +          (lib.optionalString (cfg.ensureDefaultPrinter != null) (
> +            ensureDefaultPrinter cfg.ensureDefaultPrinter
> +          ))
> +          # Note: if cupsd is "stateless" the service can't be stopped,
> +          # otherwise the configuration will be wiped on the next start.
> +          (lib.optionalString (
> +            with config.services.printing; startWhenNeeded && !stateless
> +          ) "systemctl stop cups.service")

Implemented. Wrote the following comment:

> if CUPS is configured only to start when it's needed,  we can kill the service
> once the printer setup is done. However, if stateless is configured then we
> can't shut down the servive without losing the printers (and classes) we
> *just* configured.
