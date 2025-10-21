From: "acuteaura" <acuteaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adjustor: init at 3.11.8
Date: Tue, 21 Oct 2025 21:01:08 +0000
Message-ID: <453542.rc2449691779@nixpkgs.nixlore.dev>
In-Reply-To: <453542.rc2449140574@nixpkgs.nixlore.dev>
References: <453542@nixpkgs.nixlore.dev> <453542.rc2449140574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453542#discussion_r2449691779
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/handheld-daemon.nix b/nixos/modules/services/hardware/handheld-daemon.nix
> @@ -26,35 +38,48 @@ in
> [...]
> +      hhdPackage = cfg.package.override {
> +        withAdjustor = cfg.adjustor.enable;
> +        adjustor = cfg.adjustor.package;
> +      };
> +    in
> +    mkIf cfg.enable {
> +      services.handheld-daemon.ui.enable = mkDefault true;
> +      services.handheld-daemon.adjustor.loadAcpiCallModule = mkDefault cfg.adjustor.enable;

I actually also have an `asus-wmi` powered device, that's why I added it.
