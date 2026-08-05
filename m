From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Wed, 05 Aug 2026 20:33:16 +0000
Message-ID: <524127.rc3723820652@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3672031988@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3672031988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3723820652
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

I think having an entire unit for shutting down cups is a bit heavy handed. But I really like the idea of using the naming of the let binding to state intent, that's a good one!
