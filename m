From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Wed, 05 Aug 2026 20:04:26 +0000
Message-ID: <524127.rc3723647062@nixpkgs.nixlore.dev>
In-Reply-To: <524127.rc3672038315@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.rc3672038315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3723647062
X-GitHub-Login: BenRaz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -130,29 +261,82 @@ in
> [...]
> -  config = lib.mkIf (cfg.ensurePrinters != [ ] && config.services.printing.enable) {
> -    systemd.services.ensure-printers = {
> -      description = "Ensure NixOS-configured CUPS printers";
> -      wantedBy = [ "multi-user.target" ];
> -      wants = [ "cups.service" ];
> -      after = [ "cups.service" ];
> +  config.systemd.services.ensure-classes =
> +    lib.mkIf (cfg.ensureClasses != [ ] && config.services.printing.enable)

Fixed. Good catch!
