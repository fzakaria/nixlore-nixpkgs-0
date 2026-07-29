From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Wed, 29 Jul 2026 05:43:59 +0000
Message-ID: <524127.rc3671335886@nixpkgs.nixlore.dev>
In-Reply-To: <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3671335886
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -130,29 +261,82 @@ in
> [...]
>  
> -  config = lib.mkIf (cfg.ensurePrinters != [ ] && config.services.printing.enable) {
> -    systemd.services.ensure-printers = {
> -      description = "Ensure NixOS-configured CUPS printers";
> -      wantedBy = [ "multi-user.target" ];
> -      wants = [ "cups.service" ];
> -      after = [ "cups.service" ];
> +  config.systemd.services.ensure-classes =

While `ensure-printers.service` already was a somewhat confusing name for a service, `ensure-classes.service` is yet worse as it doesn't even mention printing in the name.

Changing the name of `ensure-printers.service` would probably warrant a release note about a breaking change since someone might already be overriding this systemd service in their config, but maybe changing both services to be named `cups-ensure-printers.service` and `cups-ensure-classes.service` plus that release note is justified in this case?
