From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Wed, 29 Jul 2026 07:42:06 +0000
Message-ID: <524127.rc3672031988@nixpkgs.nixlore.dev>
In-Reply-To: <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3672031988
X-GitHub-Login: h7x4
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

I am assuming the original reasoning behind this is that provisioning these settings to a socket activated cups shouldn't leave `cups.service` it spinning afterwards.

If this assumption is correct, this should probably get an extra condition about the `ensure-classes` service not needing to run right afterwards (pointless to shut it down and start it up again I think?). If `ensure-classes` is planning to run, then that service would need to be responsible for shutting cups down once it's done.

If you do change this, it would be nice if you could also add a comment stating why this is here.
