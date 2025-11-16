From: "rickyelopez" <rickyelopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dell-bios-fan-control: init package and module
Date: Sun, 16 Nov 2025 21:40:43 +0000
Message-ID: <439978.rc2532259816@nixpkgs.nixlore.dev>
In-Reply-To: <439978.rc2531832402@nixpkgs.nixlore.dev>
References: <439978@nixpkgs.nixlore.dev> <439978.rc2531832402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439978#discussion_r2532259816
X-GitHub-Login: rickyelopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/dell-bios-fan-control.nix b/nixos/modules/services/hardware/dell-bios-fan-control.nix
> @@ -0,0 +1,48 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    # see ref in aur: https://aur.archlinux.org/cgit/aur.git/tree/dell-bios-fan-control.service?h=dell-bios-fan-control-git
> +    systemd.services.dell-bios-fan-control = {
> +      description = "Disables BIOS control of fans at boot.";
> +      wants = [ "dell-bios-fan-control-resume.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      before = [ "i8kmon.service" ];

yeah definitely needs `i8k`, although I will note that I didn't need to explicitly enable or load it on my system. I can add it explicitly, though
