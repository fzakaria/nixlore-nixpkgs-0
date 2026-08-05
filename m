From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Wed, 05 Aug 2026 20:38:47 +0000
Message-ID: <524127.rc3723855405@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3671335886@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3671335886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3723855405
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

It's certainly a lot better, although it will cause more churn when or if eventually renaming both in the future. I do think it would be reasonable to just fix both right now since you're already making some significant changes, but if you'd rather go with the `ensure-printer-classes.service` plan then I'm not going to block on it :)
