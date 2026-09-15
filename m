From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Tue, 15 Sep 2026 06:30:11 +0000
Message-ID: <524127.rc4012648977@nixpkgs.nixlore.dev>
In-Reply-To: <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r4012648977
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -53,6 +129,72 @@ in
> [...]
> +                printers in this list must also be present in
> +                config.hardware.printers.ensurePrinters. Specifying a symblic
> +                name here that does not match any of those printers is
> +                considered a hard error.
> +
> +                ::: {.warning}
> +                Print jobs to this class will quietly fail if there are no
> +                printers in this class. CUPS reports them as pending

Why don't we assert that classes are nonempty?
